# Telia themed zsh prompt (zsh port of telia_prompt.sh, same look and logic).
# Telia Purple = #990AE3 (from the official telia.se logo).
# Truecolor when available (e.g. iTerm2, VS Code), else 256-color fallback.
setopt PROMPT_SUBST
autoload -Uz add-zsh-hook

if [[ $COLORTERM == truecolor || $COLORTERM == 24bit ]]; then
    TELIA_FG="38;2;153;10;227"
    TELIA_BG="48;2;153;10;227"
else
    TELIA_FG="38;5;128"
    TELIA_BG="48;5;128"
fi

# %{ ... %} marks escape sequences as zero-width (zsh equivalent of bash \[ \])
_e() { print -rn -- "%{"$'\e'"[${1}m%}"; }
FMT_BOLD=$(_e 1)
FMT_RESET=$(_e 0)
FG_BLACK=$(_e 30)
FG_WHITE=$(_e 97)
FG_LIGHT_GRAY=$(_e 37)
BG_LIGHT_GRAY=$(_e 47)
FG_TELIA=$(_e "$TELIA_FG")
BG_TELIA=$(_e "$TELIA_BG")
BG_YELLOW=$(_e 43)
BG_GREEN=$(_e 42)
FG_YELLOW=$(_e 33)
FG_GREEN=$(_e 32)

# Builds the git segment: yellow = uncommitted changes, green = clean
_telia_git() {
    TELIA_GIT=""
    local branch
    branch=$(git branch --show-current 2>/dev/null) || return
    [[ -z $branch ]] && branch=$(git rev-parse --short HEAD 2>/dev/null)
    [[ -z $branch ]] && return
    # Escape % so branch names are not treated as prompt escapes
    branch=${branch//\%/%%}
    local bg fg
    if [[ -n $(git status -s 2>/dev/null) ]]; then
        bg=$BG_YELLOW; fg=$FG_YELLOW
    else
        bg=$BG_GREEN; fg=$FG_GREEN
    fi
    TELIA_GIT="${bg}"$'\ue0b0'" ${FG_BLACK}${FMT_BOLD} ${branch} ${FMT_RESET}${fg}"$'\ue0b0'
}

_telia_precmd() {
    TELIA_CLOCK=$(date "+%H:%M:%S")
    _telia_git
}
add-zsh-hook precmd _telia_precmd

PROMPT=$'\n'"${FG_TELIA}╭─"
PROMPT+="${FG_TELIA}"$'\ue0b2'
PROMPT+="${BG_TELIA}${FG_WHITE}${FMT_BOLD} \${TELIA_CLOCK} "
PROMPT+="${BG_LIGHT_GRAY}${FG_BLACK}${FMT_BOLD} %n@%m "
PROMPT+="${FG_BLACK}%~ "
PROMPT+="${FMT_RESET}${FG_LIGHT_GRAY}"
PROMPT+="\${TELIA_GIT}"$'\n'
PROMPT+="${FG_TELIA}╰ "
PROMPT+="${FG_TELIA}%(!.#.\$) "$'\ue0b0'" "
PROMPT+="${FMT_RESET}"
