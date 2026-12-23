{
  inputs,
  cell,
}: {
  default = import inputs.nixpkgs {
    system = inputs.nixpkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };

  unstable = import inputs.nixpkgs-unstable {
    system = inputs.nixpkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };
}
