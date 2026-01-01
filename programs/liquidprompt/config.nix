{ pkgs, ... }:
{
  xdg.configFile.liquidpromptrc.text = ''
    eval "$(grep '^\s*LP_ENABLE_\w\+=''${LP_ENABLE_\w\+:-1}' "${pkgs.liquidprompt}/bin/liquidprompt" | sed 's/^\s*\(\w\+=\).*/\10/')"

    LP_ENABLE_CHROOT=1
    LP_ENABLE_COLOR=1
    LP_ENABLE_DETACHED_SESSIONS=1
    LP_ENABLE_DISPLAY=1
    LP_ENABLE_ENV_VARS=1
    LP_ENABLE_ERROR=1
    LP_ENABLE_GIT=1
    LP_ENABLE_JOBS=1
    LP_ENABLE_MULTIPLEXER=1
    LP_ENABLE_PATH=1
    LP_ENABLE_PERM=1
    LP_ENABLE_RUNTIME=1
    LP_ENABLE_SCREEN_TITLE=1
    LP_ENABLE_SHLVL=1
    LP_ENABLE_SHORTEN_PATH=1
    LP_ENABLE_TITLE=1
    LP_ENABLE_TMUX_TITLE_PANES=1

    LP_MARK_DISABLED=×

    LP_PATH_KEEP=1
    LP_PATH_LENGTH=20

    _lp_vcs_bookmark() { return 2; }
    _lp_vcs_commits_off_remote() { return 2; }
    _lp_vcs_head_status() { return 2; }
    _lp_vcs_stash_count() { return 2; }
    _lp_vcs_uncommitted_files() { return 2; }
    _lp_vcs_untracked_files() { return 2; }
  '';
}
