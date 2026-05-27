{
  description = "A reproducible Python development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs }: let
    system = "x86_64-linux"; # Or your specific system, e.g., "aarch64-darwin"
    pkgs = import nixpkgs { inherit system; };

    pythonEnv = pkgs.python3.withPackages (ps: with ps; [
      # Add your Python packages here
      cryptography
      requests
      urllib3
    ]);

  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = with pkgs; [
        pythonEnv
        # Add other system tools you might need here (e.g., git, gcc, etc.)
        #git
        #gcc
      ];
      # Optional: define a shell hook to run commands on entering the environment
      shellHook = ''
        echo "Welcome to the Nix-powered Python development environment!"
      '';
    };
  };
}
