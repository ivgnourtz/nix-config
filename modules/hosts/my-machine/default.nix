{ self, inputs, ... }: {
  flake.nixosConfigurations.ivgnourtz = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.myMachineConfiguration
    ];
  };
}
