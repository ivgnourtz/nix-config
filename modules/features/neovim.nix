{ self, inputs, ... }: {

    flake.nixosModules.neovim = { pkgs, ... }: {
        environment.systemPackages = [
            self.packages.${pkgs.stdenv.hostPlatform.system}.myNeovim
        ];
    };

  perSystem = { pkgs, ... }: {
    packages.myNeovim = inputs.wrapper-modules.wrappers.neovim.wrap {
      inherit pkgs;
    
      settings = {};
    };
  };


}