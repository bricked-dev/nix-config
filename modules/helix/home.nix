{
  config,
  lib,
  pkgs,
  ...
}: let
  inherit (lib.meta) getExe getExe';
  inherit (lib.modules) mkIf;

  cfg = config.programs.helix;
in {
  config = mkIf cfg.enable {
    programs.helix = {
      settings = {
        editor = {
          auto-format = false;
          cursor-shape.insert = "bar";
          file-picker.hidden = false;
          line-number = "relative";
          soft-wrap.enable = true;
          whitespace.render.tab = "all";
        };
      };

      languages = {
        language-server = {
          # Astro language server
          astro-ls = {
            command = getExe pkgs.astro-language-server;
            args = ["--stdio"];
            config = {
              typescript.tsdk = "${pkgs.typescript}/lib/node_modules/typescript/lib";
              environment = "node";
            };
          };

          # Bash language server
          bash-language-server.command = getExe pkgs.bash-language-server;

          # Markdown language server
          marksman.command = getExe pkgs.marksman;

          # Nix language server
          nixd.command = getExe pkgs.nixd;

          # Nu language server
          nu.command = getExe pkgs.nushell;

          # Python language server
          pylsp.command = getExe pkgs.python313Packages.python-lsp-server;

          # Rust language server
          rust-analyzer = {
            command = getExe' config.programs.rust.package "rust-analyzer";

            # Rust linter
            config.check.command = "clippy";
          };

          # TOML language server
          tombi.command = getExe pkgs.tombi;

          # Typst language server
          tinymist.command = getExe pkgs.tinymist;

          # TypeScript language server
          typescript-language-server.command = getExe' pkgs.typescript-language-server "typescript-language-server";

          # CSS language server
          vscode-css-language-server.command = getExe' pkgs.vscode-langservers-extracted "vscode-css-language-server";

          # ESLint language server
          vscode-eslint-language-server.command = getExe' pkgs.vscode-langservers-extracted "vscode-eslint-language-server";

          # HTML language server
          vscode-html-language-server.command = getExe' pkgs.vscode-langservers-extracted "vscode-html-language-server";

          # JSON language server
          vscode-json-language-server = {
            command = getExe' pkgs.vscode-langservers-extracted "vscode-json-language-server";
            config.json.schemas = [
              {
                fileMatch = ["package.json"];
                url = "https://www.schemastore.org/package.json";
              }
              {
                fileMatch = ["tsconfig*.json"];
                url = "https://www.schemastore.org/tsconfig.json";
              }
            ];
          };

          # Kotlin language server
          kotlin-language-server.command = getExe pkgs.kotlin-language-server;

          # YAML language server
          yaml-language-server.command = getExe pkgs.yaml-language-server;

          # Zig language server
          zls = {
            command = getExe pkgs.zls;

            # Zig linter
            config.check.command = getExe pkgs.zig-zlint;
          };
        };

        language = map (name: {
          inherit name;
          language-servers = ["typescript-language-server" "vscode-eslint-language-server"];
        }) ["javascript" "jsx" "typescript" "tsx"];
      };
    };
  };
}
