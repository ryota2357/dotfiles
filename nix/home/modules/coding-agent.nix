{ pkgs, lib, ... }:
let
  llm-agents = pkgs.llm-agents;
in
{
  home.packages = [
    (pkgs.writeShellApplication {
      name = "claude";
      runtimeInputs = [
        pkgs.bashInteractive # zsh だと bash を想定したコマンドが単語分割などで失敗することがあるので
        llm-agents.claude-code
      ];
      text = ''
        export SHELL="${lib.getExe pkgs.bashInteractive}"
        export CLAUDE_CODE_SHELL="$SHELL"
        exec claude "$@"
      '';
    })
    # llm-agents.codex
    (pkgs.writeShellApplication {
      name = "agy";
      runtimeInputs = [ llm-agents.antigravity-cli ];
      # .nix-profile/ 以下の shell での実行が原因で auto での実行が阻まれることがあるので
      text = ''
        export SHELL="/bin/zsh"
        exec agy "$@"
      '';
    })
    (pkgs.writeShellApplication {
      name = "copilot";
      runtimeInputs = [
        pkgs.bashInteractive # https://github.com/github/copilot-cli/issues/731
        llm-agents.copilot-cli
      ];
      text = ''
        export SHELL="${lib.getExe pkgs.bashInteractive}"
        exec copilot "$@"
      '';
    })
  ];

  home.file = {
    ".claude/settings.json".source = ../../../coding-agent/claude-code/settings.json;
    ".claude/CLAUDE.md".source = ../../../coding-agent/AGENTS.md;
    ".claude/skills".source = ../../../coding-agent/skills;

    ".codex/AGENTS.md".source = ../../../coding-agent/AGENTS.md;
    ".codex/rules/permission.rules".source = ../../../coding-agent/codex/permission.rules;

    ".gemini/antigravity-cli/settings.json".source = ../../../coding-agent/antigravity-cli/settings.json;
    ".gemini/GEMINI.md".source = ../../../coding-agent/AGENTS.md;
    ".gemini/antigravity-cli/skills".source = ../../../coding-agent/skills;

    ".copilot/copilot-instructions.md".source = ../../../coding-agent/AGENTS.md;
    ".agents/skills".source = ../../../coding-agent/skills;
  };
}
