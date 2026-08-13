{ self, inputs, ... }: {
    
    flake.nixosModules.starship = { pkgs, lib, ... }: {
        programs.starship = {
            enable = true;
            package = self.packages.${pkgs.stdenv.hostPlatform.system}.myStarship;
        };
    };

    perSystem = { pkgs, lib, self', ... }: {
        packages.myStarship = inputs.wrapper-modules.wrappers.starship.wrap {
            inherit pkgs;
            
         
            settings = {
                add_newline = false;
                command_timeout = 1000;

                format = ''
                    $os\
                    $directory\
                    $git_branch\
                    $git_status\
                    $git_state\
                    $fill\
                    $cmd_duration\
                    $line_break\
                    $character
                '';

                right_format = ''
                    $nix_shell\
                    $nodejs\
                    $rust\
                    $golang\
                    $python\
                    $package
                '';

                fill.symbol = " ";

                os = {
                    disabled = false;

                    symbols = {
                        NixOS = " ";
                        Ubuntu = " ";
                        Arch = " ";
                        Debian = " ";
                        Fedora = " ";
                        Macos = " ";
                        Windows = "󰍲 ";
                    };
                };

                character = {
                    success_symbol = "[❯](bold green)";
                    error_symbol = "[❯](bold red)";
                    vimcmd_symbol = "[❮](bold blue)";
                };

                directory = {
                    style = "bold blue";
                    truncation_length = 3;
                    truncate_to_repo = true;
                    home_symbol = "󰋜 ~";
                    read_only = "󰌾";
                    read_only_style = "bold red";
                };

                git_branch = {
                    symbol = "󰊢 ";
                    style = "bold mauve";
                    format = "[$symbol$branch]($style) ";
                };

                git_status = {
                    style = "bold red";
                    format = "([$all_status$ahead_behind]($style))";
                };

                git_state = {
                    style = "bold yellow";
                };

                cmd_duration = {
                    min_time = 500;
                    format = "[󰔟 $duration](yellow)";
                };

                nix_shell = {
                    symbol = " ";
                    format = "[$symbol$name](bold blue) ";
                };

                nodejs = {
                    symbol = " ";
                    format = "[$symbol($version )](bold green)";
                };

                rust = {
                    symbol = " ";
                    format = "[$symbol($version )](bold red)";
                };

                golang = {
                    symbol = " ";
                    format = "[$symbol($version )](bold cyan)";
                };

                python = {
                    symbol = " ";
                    format = "[$symbol($version )](bold yellow)";
                };

                package = {
                    symbol = "󰏗 ";
                    format = "[$symbol$version](bold lavender)";
                };

                username.disabled = true;
                hostname.disabled = true;
                shell.disabled = true;
                battery.disabled = true;
                memory_usage.disabled = true;
                docker_context.disabled = true;
                kubernetes.disabled = true;
                aws.disabled = true;
                gcloud.disabled = true;
                azure.disabled = true;
                terraform.disabled = true;
                time.disabled = true;
            };

     
        };
    };
}