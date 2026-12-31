{ inputs, ... }:
{
  flake.modules.homeManager.at3mic = { config, lib, pkgs, ... }:
    let
      system = pkgs.stdenv.hostPlatform.system;
      loader = "${inputs.sunbird.packages.${system}.site.passthru.parts.linux-x86_64}/libphoenix-linux-x86_64.so";
      trayPython = pkgs.python3.withPackages (ps: [ ps.pygobject3 ]);
      extraTools = lib.makeBinPath [
        pkgs.glib
        pkgs.libnotify
        pkgs.libsecret
        pkgs.wl-clipboard
        pkgs.xclip
        pkgs.xsel
      ];

      # Reuse nixpkgs' native Discord Phoenix wrapper and add Sunbird's loader,
      # tray Python, runtime tools and the Ayatana AppIndicator typelib.
      phoenix = (pkgs.discord-phoenix.override { useFHSEnv = false; }).overrideAttrs (old: {
        nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.gobject-introspection ];
        buildInputs = old.buildInputs ++ [ pkgs.libayatana-appindicator ];
        preFixup = builtins.replaceStrings
          [ "--suffix XDG_DATA_DIRS :" ]
          [ ''
            --run 'export LD_PRELOAD="${loader}''${LD_PRELOAD:+:$LD_PRELOAD}"' \
            --prefix PATH : ${trayPython}/bin \
            --suffix PATH : ${extraTools} \
            --suffix XDG_DATA_DIRS :'' ]
          old.preFixup;
      });

      sunbird = pkgs.writeShellApplication {
        name = "sunbird";
        text = ''
          gate_only=
          while [ "$#" -gt 0 ]; do
            case "$1" in
              --no-runtime|--gate-only)
                gate_only=1
                shift
                ;;
              *)
                break
                ;;
            esac
          done
          if [ -n "$gate_only" ]; then
            export SUNBIRD_GATE_ONLY=1
          fi
          exec ${phoenix}/bin/discord-phoenix "$@"
        '';
      };

      seedRoot = ../../configs/sunbird;
      launcher = "${config.xdg.dataHome}/sunbird/sunbird";
      runtimeHome = "${config.xdg.dataHome}/discord-phoenix/sunbird";
      applicationsDir = "${config.xdg.dataHome}/applications";
      autostartEntry = "${config.xdg.configHome}/autostart/sunbird.desktop";

      desktopEntries = {
        "sunbird.desktop" = pkgs.writeText "sunbird.desktop" ''
          [Desktop Entry]
          Type=Application
          Name=Sunbird
          Comment=Discord with Sunbird
          Exec="${launcher}" %U
          Icon=tools.sunbird.Sunbird
          Terminal=false
          Categories=Network;InstantMessaging;
          MimeType=x-scheme-handler/discord;
        '';

        "com.discord.libdiscord.desktop" = pkgs.writeText "com.discord.libdiscord.desktop" ''
          [Desktop Entry]
          Type=Application
          Name=Discord
          Comment=Discord with Sunbird
          Exec="${launcher}" %U
          Icon=tools.sunbird.Sunbird
          StartupWMClass=com.discord.libdiscord
          NoDisplay=true
          Terminal=false
          Categories=Network;InstantMessaging;
          MimeType=x-scheme-handler/discord;
        '';

        "sunbird-gate-only.desktop" = pkgs.writeText "sunbird-gate-only.desktop" ''
          [Desktop Entry]
          Type=Application
          Name=Sunbird (access gate only)
          Comment=Discord past the access gate, without plugins
          Exec="${launcher}" --no-runtime %U
          Icon=tools.sunbird.Sunbird
          Terminal=false
          Categories=Network;InstantMessaging;
        '';
      };

      autostartFile = pkgs.writeText "sunbird-autostart.desktop" ''
        [Desktop Entry]
        Type=Application
        Name=Sunbird
        Comment=Discord with Sunbird
        Exec="${launcher}"
        Icon=discord
        Terminal=false
        X-GNOME-Autostart-enabled=true
      '';

      installDesktopEntries = lib.concatStringsSep "\n" (
        lib.mapAttrsToList (name: file: ''
          if [ ! -e "$applications_dir/${name}" ]; then
            run install -Dm644 ${lib.escapeShellArg "${file}"} "$applications_dir/${name}"
          fi
        '') desktopEntries
      );
    in
    {
      home.packages = [ sunbird ];

      xdg.dataFile = {
        # Stable launcher path used by Sunbird's launcher discovery, autostart
        # entry and desktop entries, regardless of the current package build.
        "sunbird/sunbird".source = "${sunbird}/bin/sunbird";

        "icons/hicolor/scalable/apps/tools.sunbird.Sunbird.svg".source =
          seedRoot + "/tools.sunbird.Sunbird.svg";
      };

      xdg.mimeApps = {
        enable = true;
        defaultApplications."x-scheme-handler/discord" = "sunbird.desktop";
      };

      # Sunbird writes launcher.conf, plugins.json, downloaded plugins and the
      # custom app icon in place, replacing files by rename. Keep its runtime
      # directory and desktop entries writable instead of linking mutable
      # files to the Nix store. Seed only the JSON config once from the
      # Windows install; the client downloads and updates plugins itself, and
      # later changes made inside Sunbird survive rebuilds.
      home.activation.sunbird = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        runtime_home=${lib.escapeShellArg runtimeHome}
        seed_root=${lib.escapeShellArg "${seedRoot}"}
        applications_dir=${lib.escapeShellArg applicationsDir}
        autostart_entry=${lib.escapeShellArg autostartEntry}

        seed_file() {
          local src="$1"
          local dst="$2"
          if [ ! -e "$dst" ]; then
            run install -Dm644 "$src" "$dst"
          fi
        }

        run mkdir -p "$runtime_home" "$applications_dir"
        seed_file "$seed_root/launcher.conf" "$runtime_home/launcher.conf"
        seed_file "$seed_root/plugins.json" "$runtime_home/plugins.json"

        ${installDesktopEntries}

        if [ ! -e "$runtime_home/.nix-seeded" ]; then
          if grep -Eq '^[[:space:]]*auto_start[[:space:]]*=[[:space:]]*true[[:space:]]*$' "$runtime_home/launcher.conf"; then
            if [ ! -e "$autostart_entry" ]; then
              run install -Dm644 ${lib.escapeShellArg "${autostartFile}"} "$autostart_entry"
            fi
          fi
          run touch "$runtime_home/.nix-seeded"
        fi

        run ${pkgs.desktop-file-utils}/bin/update-desktop-database "$applications_dir" >/dev/null 2>&1 || true
      '';
    };
}
