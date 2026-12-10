{
  description = "A nixvim configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nixvim, flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem =
        { system, ... }:
        let
          pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          nixvimLib = nixvim.lib.${system};
          nixvim' = nixvim.legacyPackages.${system};
          nixvimModule = {
            inherit pkgs;
            module = import ./config;
          };
          nvim = nixvim'.makeNixvimWithModule nixvimModule;
        in
        {
          formatter = pkgs.nixfmt;

          checks = {
            default = nixvimLib.check.mkTestDerivationFromNixvimModule nixvimModule;

            lsp = pkgs.runCommand "nvim-lsp-check" { nativeBuildInputs = [ nvim ]; } ''
              export HOME=$TMPDIR
              nvim --headless -c "lua for _, s in ipairs({ 'rust_analyzer', 'clangd', 'nixd', 'gopls' }) do if not vim.lsp.config[s] then vim.api.nvim_err_writeln('missing LSP: ' .. s); vim.cmd('cquit 1') end end" -c q
              touch $out
            '';
          };

          packages = {
            default = nvim;
          };
        };
    };
}
