{ seft, inputs, ... }: {

    flake.nixosModules.myMachineHardware = {config, lib, pkgs, modulesPath, ... }: {

    imports =
        [ (modulesPath + "/installer/scan/not-detected.nix")
        ];

    boot.initrd.availableKernelModules = [ "nvme" "xhci_pci" "usbhid" "usb_storage" "sd_mod" "sdhci_pci" ];
    boot.initrd.kernelModules = [ ];
    boot.kernelModules = [ "kvm-amd" ];
    boot.extraModulePackages = [ ];

    fileSystems."/" =
        {
            device = "/dev/disk/by-uuid/f8e02ec1-6a23-46c6-851c-3185d3f2f23d";
            fsType = "ext4";
        };

    fileSystems."/boot" =
        {
            device = "/dev/disk/by-uuid/A941-894F";
            fsType = "vfat";
            options = [ "fmask=0077" "dmask=0077" ];
        };

    swapDevices = [ ];

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };

}
