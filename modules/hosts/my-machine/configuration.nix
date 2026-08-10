{ self, inputs, ... }: {

  flake.nixosModules.myMachineConfiguration = { pkgs, lib, ... }: {
    imports = [
        self.nixosModules.myMachineHardware
        self.nixosModules.niri
        self.nixosModules.kitty
        self.nixosModules.neovim
        self.nixosModules.starship
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];

    boot.loader.systemd-boot.enable = true;

    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "ivgnourtz";

    networking.networkmanager.enable = true;

    time.timeZone = "Asia/Ho_Chi_Minh";

    i18n.defaultLocale = "en_US.UTF-8";

    i18n.extraLocaleSettings = {
        LC_ADDRESS = "vi_VN";
        LC_IDENTIFICATION = "vi_VN";
        LC_MEASUREMENT = "vi_VN";
        LC_MONETARY = "vi_VN";
        LC_NAME = "vi_VN";
        LC_NUMERIC = "vi_VN";
        LC_PAPER = "vi_VN";
        LC_TELEPHONE = "vi_VN";
        LC_TIME = "vi_VN";
    };

    i18n.inputMethod = {
        enable = true;
        type = "fcitx5";

        fcitx5 = {
            waylandFrontend = true;
            addons = with pkgs; [
                fcitx5-gtk
                kdePackages.fcitx5-qt
                qt6Packages.fcitx5-configtool
                qt6Packages.fcitx5-unikey
            ];
        };
    };

    environment.sessionVariables = {
        GTK_IM_MODULE = "fcitx";
        QT_IM_MODULE = "fcitx";
        XMODIFIERS = "@im=fcitx";
        INPUT_METHOD = "fcitx";
    };

    services.xserver.enable = true;

    services.displayManager.sddm.enable = true;

    services.xserver.xkb = {
        layout = "us";
        variant = "";
    };

    services.printing.enable = true;

    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
        jack.enable = true;
    };

    users.users."ivgnourtz" = {
        isNormalUser = true;
        description = "ivgnourtz";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [];
        shell = pkgs.fish;
    };

    nixpkgs.config.allowUnfree = true;

    environment.systemPackages = with pkgs; [
        inputs.zen-browser.packages.${pkgs.system}.default
        nerd-fonts.sauce-code-pro
        fish
        vscode
        neovim
        kitty
        obsidian
       
         # File manager
        yazi
        kdePackages.dolphin
        kdePackages.ark

        # Search
        fd
        ripgrep
        fzf
        zoxide

        # Preview
        file
        bat
        eza
        tree
        imagemagick
        poppler
        ffmpegthumbnailer
        ffmpeg
        mediainfo
        exiftool
        glow
        jq

        # Archive
        p7zip
        zip
        unzip
        xz
        gzip
        bzip2
        zstd
        ouch

        # Clipboard & Trash
        wl-clipboard
        trash-cli

        mesa-demos
        vulkan-tools

        nodejs

        pnpm
        bun
        git

        typescript
        biome
        prettier

        eslint

        hyprpicker

        protontricks

        starship
        libreoffice

        fastfetch

    ];

    hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;

        settings = {
            General = {
                Experimental = true;
                FastConnectable = true;
            };
        };
    };

     # turn on battery service
    services.upower.enable = true;


    # active shell
    programs = {
        bash = {
            enable = true;
        };

        zsh = {
            enable = true;
        };

        fish = {
            enable = true;
            interactiveShellInit = ''
                ${lib.getExe self.packages.${pkgs.system}.myStarship} init fish | source
            '';
        };
    };

    nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
    };

    nix.optimise = {
        automatic = true;
    };

    # programs.steam = {
    #     enable = true;
    #     gamescopeSession.enable = true;
    #     remotePlay.openFirewall = true;
    #     dedicatedServer.openFirewall = true;
    #     extraCompatPackages = with pkgs; [
    #         proton-ge-bin
    #     ];
    # };

    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    services.power-profiles-daemon.enable = true;

    zramSwap = {
        enable = true;
        memoryPercent = 50;
    };

    hardware.enableRedistributableFirmware = true;

    # services.scx = {
    #     enable = true;
    #     scheduler = "scx_bpfland";
    # };

    # boot.kernelPackages = pkgs.linuxPackages_latest;
    # services.fstrim.enable = true;
    # programs.gamemode.enable = true;
    networking.networkmanager.wifi.powersave = false;

    system.stateVersion = "26.05";

    # shutdown issue??
    boot.blacklistedKernelModules = [
        "sp5100_tco"
    ];


  };
}
