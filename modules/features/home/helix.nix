{...}: {
  flake.modules.homeManager.helix = {pkgs, ...}: {
    programs.helix = {
      enable = true;

      settings = {
        theme = "noctalia";

        editor = {
          default-yank-register = "+";
          true-color = true;
          line-number = "relative";
          cursorline = true;
          bufferline = "multiple";
          soft-wrap.enable = true;
        };

        keys.normal.space.e = [
          ":sh rm -f /tmp/unique-file"
          ":insert-output yazi \"%{buffer_name}\" --chooser-file=/tmp/unique-file"
          ":sh printf \"\\x1b[?1049h\\x1b[?2004h\" > /dev/tty"
          ":open %sh{cat /tmp/unique-file}"
          ":redraw"
        ];
      };

      languages = {
        language-server.ltex-ls-plus = {
          command = "ltex-ls-plus";
          config.ltex = {
            language = "en-US";
            diagnosticSeverity = "warning";
          };
        };

        language = [
          # JavaScript / TypeScript
          {
            name = "javascript";
            scope = "source.js";
            file-types = [
              "js"
              "mjs"
              "cjs"
              "rules"
              "es6"
              "pac"
            ];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "jsx";
            scope = "source.jsx";
            file-types = ["jsx"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "typescript";
            scope = "source.ts";
            file-types = ["ts" "mts" "cts"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "tsx";
            scope = "source.tsx";
            file-types = ["tsx"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # JSON
          {
            name = "json";
            scope = "source.json";
            file-types = [
              "json"
              "arb"
              "ipynb"
              "geojson"
              "gltf"
              "webmanifest"
              "jsonl"
            ];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "jsonc";
            scope = "source.json";
            file-types = ["jsonc"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # CSS
          {
            name = "css";
            scope = "source.css";
            file-types = ["css"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "scss";
            scope = "source.scss";
            file-types = ["scss"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # HTML / Vue
          {
            name = "html";
            scope = "text.html.basic";
            file-types = [
              "html"
              "htm"
              "shtml"
              "xhtml"
              "xht"
              "jsp"
              "asp"
              "aspx"
            ];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }
          {
            name = "vue";
            scope = "source.vue";
            file-types = ["vue"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # Markdown
          {
            name = "markdown";
            scope = "source.md";
            file-types = [
              "md"
              "livemd"
              "markdown"
              "mdx"
              "mkd"
              "mkdn"
              "mdwn"
              "mdown"
            ];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
            language-servers = ["marksman" "ltex-ls-plus"];
          }

          # YAML
          {
            name = "yaml";
            scope = "source.yaml";
            file-types = ["yml" "yaml"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # GraphQL
          {
            name = "graphql";
            scope = "source.graphql";
            file-types = ["gql" "graphql" "graphqls"];
            formatter = {
              command = "prettier";
              args = ["--stdin-filepath" "%{buffer_name}"];
            };
            auto-format = true;
          }

          # Nix
          {
            name = "nix";
            formatter = {
              command = "alejandra";
            };
            auto-format = true;
          }
        ];
      };

      extraPackages = with pkgs; [
        prettier
        alejandra
        ruff
        pyright
        rustfmt
        rust-analyzer
        stylua
        gofumpt
        gopls
        shfmt
        taplo
        clang-tools
        nil
        marksman
        ltex-ls-plus
      ];
    };
  };
}
