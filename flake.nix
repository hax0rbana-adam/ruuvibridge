{
  description = "A Nix-flake-based Ansible development environment";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs }:
  let
    supportedSystems = [ "x86_64-linux" "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];
    forEachSupportedSystem = f: nixpkgs.lib.genAttrs supportedSystems (system: f {
      pkgs = import nixpkgs { inherit system; };
    });
  in
  {
    devShells = forEachSupportedSystem ({ pkgs }: {
      default = pkgs.mkShell {
        packages = with pkgs; [
          ansible
        ]
        ++
        ## Linux only
        pkgs.lib.optionals pkgs.stdenv.isLinux (with pkgs; [
          inotify-tools
          libnotify
        ])
        ++
        ## macOS only
        pkgs.lib.optionals pkgs.stdenv.isDarwin (with pkgs; [
          terminal-notifier
        ]);
      };
    });
  };
}
