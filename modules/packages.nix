{ inputs, ... }:
{
  flake.nixosModules.packages =
    { pkgs, lib, ... }:
    {
      environment.systemPackages = with pkgs; [
        # terminals
        alacritty
        herdr
        kitty
        screen

        # shell
        atuin
        direnv
        zsh

        # desktop
        discord
        ffmpeg
        firefox
        mpv
        signal-desktop
        spotify
        thunderbird

        # wayland
        brightnessctl
        dunst
        fuzzel
        grim
        slurp
        wl-clipboard
        wofi
        # hyprland
        # hyprpaper
        # hyprshot
        # waybar

        # documents
        typst

        # networking
        aria2
        curl
        dnsutils
        doggo
        ipcalc
        ldns
        mtr
        nmap
        socat
        wget

        # development
        gcc
        gitFull
        github-cli
        just
        pkg-config
        shellcheck

        # files
        eza
        fd
        file
        fzf
        gnutar
        nnn
        p7zip
        tree
        unzip
        xz
        zip
        zstd

        # text
        bat
        cloc
        gnused
        jq
        ripgrep

        # system
        bottom
        htop
        killall
        nix-index
        which

        # hardware
        gptfdisk
        minicom
        parted
        usbutils

        # security
        age
        gnupg
        nono
        passage

        # virtualization
        nixos-generators
        nixos-shell
        qemu
      ];

      nixpkgs.config.allowUnfree = true;
      #nixpkgs.config.allowUnfreePredicate =
      #  pkg:
      #  builtins.elem (lib.getName pkg) [
      #    "discord"
      #    "claude-code"
      #  ];
    };
}
