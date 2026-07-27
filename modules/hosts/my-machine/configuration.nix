{ self, inputs, ... }: {

  flake.nixosModules.myMachineConfiguration = { pkgs, lib, ... }: {
    # import any other modules from here
    imports = [
        self.nixosModules.myMachineHardware
        self.nixosModules.niri
        self.nixosModules.kitty
        self.nixosModules.neovim
        self.nixosModules.starship
    ];

    nix.settings.experimental-features = [ "nix-command" "flakes" ];


    # Bootloader.
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = "ivgnourtz";

    # Enable networking
    networking.networkmanager.enable = true;

    # Set your time zone.
    time.timeZone = "Asia/Ho_Chi_Minh";

    # Select internationalisation properties.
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

    # add fcitx5 input method unikey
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

    # Enable the X11 windowing system.
    # You can disable this if you're only using the Wayland session.
    services.xserver.enable = true;

    # Enable the KDE Plasma Desktop Environment.
    services.displayManager.sddm.enable = true;
    # services.desktopManager.plasma6.enable = true;

    # Configure keymap in X11
    services.xserver.xkb = {
        layout = "us";
        variant = "";
    };

    # Enable CUPS to print documents.
    services.printing.enable = true;

    # Enable sound with pipewire.
    services.pulseaudio.enable = false;
    security.rtkit.enable = true;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users."ivgnourtz" = {
        isNormalUser = true;
        description = "ivgnourtz";
        extraGroups = [ "networkmanager" "wheel" ];
        packages = with pkgs; [];
        shell = pkgs.fish;
    };

    # Allow unfree packages
    nixpkgs.config.allowUnfree = true;

    # List packages installed in system profile. To search, run:
    # $ nix search wget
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

    ];

    # turn on bluetooth
    hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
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

    programs.steam = {
        enable = true;

        remotePlay.openFirewall = true;
        dedicatedServer.openFirewall = true;
    };

    hardware.graphics = {
        enable = true;

        enable32Bit = true;
    };

    services.power-profiles-daemon.enable = true;


    nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 14d";
    };

    nix.optimise = {
        automatic = true;
    };

    system.stateVersion = "26.05";


  };
}
