{ self, inputs, ... }: {

  flake.nixosModules.myMachineConfiguration = { pkgs, lib, ... }: {
    imports = [
        self.nixosModules.myMachineHardware
        # self.nixosModules.niri
        # self.nixosModules.kitty
        # self.nixosModules.neovim
        # self.nixosModules.starship

        inputs.home-manager.nixosModules.home-manager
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

    services.displayManager.sddm = {
        enable = true;
        wayland.enable = true;
    };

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

    fonts.packages = with pkgs; [
        nerd-fonts.sauce-code-pro
        maple-mono.truetype
    ];

    services.cloudflare-warp.enable = true;
    services.resolved = {
        enable = true;
        dnssec = "false";
        dnsovertls = "true";
    };
    networking.nameservers = [ "1.1.1.1#cloudflare-dns.com" "8.8.8.8#dns.google" ];

    environment.systemPackages = with pkgs; [

        # Browser
        inputs.zen-browser.packages.${pkgs.system}.default
        inputs.luciole.packages.${pkgs.system}.default

        pkgs.cloudflare-warp    

        discord-ptb
       

        # Shell / Terminal
        fish

        # Editor / IDE
        vscode

        # Productivity
        obsidian
        libreoffice

        # File Managers
        yazi
        thunar
        thunar-volman
        xarchiver

        # Thunar / GTK Integration
        xfconf
        tumbler
        gdk-pixbuf

        # Image Viewer
        loupe

        # Preview / Media
        file
        bat
        eza
        tree
        imagemagick
        poppler
        ffmpeg
        ffmpegthumbnailer
        mediainfo
        exiftool
        glow
        jq

        # Archives
        p7zip
        zip
        unzip
        xz
        gzip
        bzip2
        zstd
        ouch
        unrar

        # Search / Navigation
        fd
        ripgrep
        fzf
        zoxide

        # Clipboard / Trash
        wl-clipboard
        trash-cli

        # Graphics / GPU
        mesa-demos
        vulkan-tools
        hyprpicker

        # Development - Runtime
        nodejs
        pnpm
        bun

        # Development - Languages / Tooling
        typescript
        biome
        prettier
        eslint

        # Version Control
        git

        # Gaming
        protontricks

        # System / Utilities
        fastfetch
        glib

        
        opencode
        python3
        claude-code
        llama-cpp

        via
        btop
        google-chrome
        cliamp
        superfile
        posting 
        pkgs.librewolf
    ];

    environment.pathsToLink = [
        "share/thumbnailers"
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
            # interactiveShellInit = ''
            #     ${lib.getExe self.packages.${pkgs.system}.myStarship} init fish | source
            #     source "$HOME/.config/vite-plus/env.fish"
            # '';
            # interactiveShellInit = ''
            #     source "$HOME/.config/vite-plus/env.fish"
            # '';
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

    programs.steam = {
        enable = true;
        gamescopeSession.enable = true;
        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
        extraCompatPackages = with pkgs; [
            proton-ge-bin
        ];
    };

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

    services.scx-loader = {
        enable = true;
        config.default_sched = "scx_bpfland";
    };

    # boot.kernelPackages = pkgs.linuxPackages_latest;
    services.fstrim.enable = true;
    programs.gamemode.enable = true;
    networking.networkmanager.wifi.powersave = false;

    system.stateVersion = "26.05";

    # shutdown issue??
    # boot.blacklistedKernelModules = [
    #     "sp5100_tco"
    # ];

    xdg.mime.defaultApplications = {
        "image/png" = "org.gnome.Loupe.desktop";
        "image/jpeg" = "org.gnome.Loupe.desktop";
        "image/webp" = "org.gnome.Loupe.desktop";
        "image/gif" = "org.gnome.Loupe.desktop";
        "image/bmp" = "org.gnome.Loupe.desktop";
        "image/tiff" = "org.gnome.Loupe.desktop";
        "image/svg+xml" = "org.gnome.Loupe.desktop";
    };

    # services.ollama = {
    #     enable = true;
    #     package = pkgs.ollama-vulkan;

    #     environmentVariables = {
    #         OLLAMA_IGPU_ENABLE = "1";
    #     };
    # };

    # boot.initrd.kernelModules = [ "amdgpu" ];
    
    services.keyd = {
        enable = true;
        keyboards.default = {
            ids = [ "0001:0001" ];
            settings.main = {
            capslock   = "leftcontrol";
            enter      = "backspace";
            rightshift = "enter";
            };
        };
    };

    services.libinput.enable = true;

    programs.nix-ld.enable = true;

    services.gvfs = {
        enable = true;
        package = pkgs.gnome.gvfs;
    };
    
    home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;

        backupFileExtension = "hm-backup";

        extraSpecialArgs = {
            inherit inputs;
            flakeSelf = self;
        };

        users.ivgnourtz = import ../../../home/ivgnourtz;
    };

    programs.niri = {
        enable = true;
        package = pkgs.niri;
    };

  };
}
