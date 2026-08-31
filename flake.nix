{
  description = "Remotional Node.js development environment";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          buildInputs = with pkgs; [
            # Node.js and package managers (using LTS with prebuilt binaries)
            nodejs_20
            nodePackages.pnpm
            nodePackages.npm
            
            # Development tools
            git
            curl
            jq
            
            # TypeScript support
            nodePackages.typescript
            nodePackages.typescript-language-server
            
            # Useful development utilities
            nodePackages.prettier
            nodePackages.eslint
          ];

          shellHook = ''
            echo "🚀 Node.js development environment"
            echo "Node version: $(node --version)"
            echo "npm version: $(npm --version)"
            echo "pnpm version: $(pnpm --version)"
            echo ""
            echo "Available commands:"
            echo "  npm install / pnpm install - Install dependencies"
            echo "  npm run dev / pnpm dev - Start development server"
            echo ""
          '';

          # Environment variables
          NODE_ENV = "development";
          PNPM_HOME = "$HOME/.local/share/pnpm";
        };
      });
}
