{ inputs, ... }: {
  perSystem = { pkgs, ... }: {
    packages.oh-my-posh = inputs.wrappers.wrappers.oh-my-posh.wrap {
      inherit pkgs;

      settings = {
        console_title_template = "{{ .Shell }} in {{ .Folder }}";
        version = 3;
        final_space = true;

        secondary_prompt = {
          template = ">> ";
          foreground = "magenta";
          background = "transparent";
        };

        transient_prompt = {
          template = "> ";
          background = "transparent";
          foreground_templates = [
            "{{ if gt .Code 0 }}red{{ end }}"
            "{{ if eq .Code 0 }}magenta{{ end }}"
          ];
        };

        blocks = [
          {
            type = "prompt";
            alignment = "left";
            newline = true;
            segments = [
              {
                type = "text";
                style = "plain";
                template = # gotemplate
                  ''
                    {{- if .Env.DEVSHELL_NAME -}}
                      {{- $parts := split "|" .Env.DEVSHELL_NAME -}}
                      {{- range $part := $parts -}}
                        {{- if $part -}}
                          {{- $sub := split "/" $part -}}
                          {{- if eq (len $sub) 2 -}}
                            <{{ index $sub "_1" }}>{{ index $sub "_0" }}</> <#7f849c>| </>
                          {{- end -}}
                        {{- end -}}
                      {{- end -}}
                    {{- end -}}
                  '';
              }
              {
                type = "text";
                style = "plain";
                template = /* gotemplate */ "<green>{{ .HostName }}</> <#7f849c>|</> ";
              }
              {
                type = "text";
                style = "plain";
                template = /* gotemplate */ "{{if and .Env.IN_NIX_SHELL (not .Env.DEVSHELL_NAME) }}<blue> nix-shell</> <#7f849c>|</> {{end}}";
              }
              {
                type = "path";
                style = "plain";
                foreground = "blue";
                background = "transparent";
                template = "{{.Path}}";
              }
              {
                type = "git";
                style = "plain";
                foreground = "green";
                background = "transparent";
                template = " {{ .HEAD }}{{ if or (.Working.Changed) (.Staging.Changed) }}<yellow>*</>{{end}}<cyan>{{if gt .Behind 0}}v{{end}}{{if gt .Ahead 0}}^{{end}}</>";
                properties = {
                  branch_icon = "";
                  cache_duration = "none";
                  commit_icon = "@";
                  fetch_status = true;
                };
              }
            ];
          }
          {
            type = "rprompt";
            overflow = "hidden";

            segments = [
              {
                type = "executiontime";
                style = "plain";
                foreground = "yellow";
                background = "transparent";
                template = "{{ .FormattedMs }}";

                properties = {
                  cache_duration = "none";
                  threshold = 5000;
                };
              }
            ];
          }
          {
            type = "prompt";
            alignment = "left";
            newline = true;

            segments = [
              {
                type = "text";
                style = "plain";
                foreground_templates = [
                  "{{if gt .Code 0}}red{{end}}"
                  "{{if eq .Code 0}}magenta{{end}}"
                ];
                background = "transparent";
                template = ">";

                properties.cache_duration = "none";
              }
            ];
          }
        ];
      };
    };
  };
}
