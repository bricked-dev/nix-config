{
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  cfg = config.programs.nushell;
in {
  config = mkIf cfg.enable {
    programs.nushell = {
      environmentVariables = {
        PROMPT_INDICATOR_VI_NORMAL = "";
        PROMPT_INDICATOR_VI_INSERT = "";
      };

      settings = {
        buffer_editor = "hx";
        cursor_shape.helix_insert = "line";
        cursor_shape.helix_normal = "block";
        edit_mode = "helix";
        rm.always_trash = true;
        show_banner = false;

        abbreviations = {
          # Unix
          cpr = "cp --recursive";
          rmr = "rm --recursive";

          # Nix
          nb = "rom build";
          nl = "nix-locate";
          nr = "rom run";
          nrp = "rom repl .";
          ns = "rom shell";

          # Flake
          nfa = "flake-edit add";
          nfc = "flake-edit change";
          nff = "flake-edit follow";
          nfi = "nix flake init";
          nfl = "nix flake lock";
          nfm = "nix flake metadata";
          nfr = "flake-edit remove";
          nfs = "nix flake show";
          nfu = "nix flake update";

          # NixOS
          nob = "nh os build .";
          nobh = "nh os build .#(hostname)-homes";
          noi = "nh os build-image --image-variant iso-installer .#installer-homes";
          nos = "nh os switch .";
          nosh = "nh os switch .#(hostname)-homes";
          nor = "nh os repl .";

          # Home Manager
          hmb = "nh home build .";
          hmr = "nh home repl .";
          hms = "nh home switch --backup-extension backup .";
          hmsn = "nh home switch --backup-extension backup /etc/nixos";

          # Git
          ga = "git add";
          gaa = "git add .";
          gap = "git add --patch";
          gc = "git commit";
          gca = "git commit --amend";
          gcan = "git commit --amend --no-edit";
          gcm = "git commit --message";
          gcp = "git cherry-pick";
          gcpa = "git cherry-pick --abort";
          gd = "git diff";
          gdc = "git diff --cached";
          gdcn = "git diff --cached --name-only";
          gdh = "git diff HEAD~ HEAD";
          gdhn = "git diff --name-only HEAD~ HEAD";
          gdn = "git diff --name-only";
          gf = "git fetch";
          gl = "git log";
          glo = "git log --oneline";
          gm = "git merge";
          gmc = "git merge --continue";
          gma = "git merge --abort";
          gp = "git push";
          gpa = "git push --all";
          gpf = "git push --force";
          gpfa = "git push --force --all";
          gpl = "git pull";
          gr = "git reset";
          grp = "git reset --patch";
          grb = "git rebase";
          grba = "git rebase --abort";
          grbc = "git rebase --continue";
          grbi = "git rebase --interactive";
          grbir = "git rebase --interactive --root";
          grm = "git rm";
          grs = "git restore";
          grsa = "git restore all";
          gs = "git switch";
          gsc = "git switch --create";
          gst = "git stash";
          gsta = "git switch apply";
        };
      };
    };
  };
}
