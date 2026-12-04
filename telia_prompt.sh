# Telia themed prompt. Same layout/logic as ikaros orginal my_bash_prompt found in github.com/ikarosbernardini/ikaros-script.
# Telia Purple = #990AE3 (from the official telia.se logo).
# Purple is used for the clock badge (white text) and the arrows/prompt char.
# Truecolor when available (e.g. VS Code), else 256-color fallback.
if [[ $COLORTERM == truecolor || $COLORTERM == 24bit ]]; then
    TELIA_FG="38;2;153;10;227"
    TELIA_BG="48;2;153;10;227"
else
    TELIA_FG="38;5;128"
    TELIA_BG="48;5;128"
fi

FMT_BOLD="\[\e[1m\]"
FMT_RESET="\[\e[0m\]"
FG_BLACK="\[\e[30m\]"
FG_WHITE="\[\e[97m\]"
FG_LIGHT_GRAY="\[\e[37m\]"
BG_LIGHT_GRAY="\[\e[47m\]"
FG_TELIA="\[\e[${TELIA_FG}m\]"
BG_TELIA="\[\e[${TELIA_BG}m\]"

parse_git_bg() {
        [[ $(git status -s 2> /dev/null) ]] && echo -e "\e[43m" || echo -e "\e[42m"
}

parse_git_fg() {
        [[ $(git status -s 2> /dev/null) ]] && echo -e "\e[33m" || echo -e "\e[32m"
}

PROMPT_COMMAND='clock=$(date "+%H:%M:%S")'
PS1="\n${FG_TELIA}╭─" # begin arrow to prompt
PS1+="${FG_TELIA}" # begin clock container
PS1+="${BG_TELIA}${FG_WHITE}${FMT_BOLD} \${clock} " # clock container
PS1+="${BG_LIGHT_GRAY}${FG_BLACK}${FMT_BOLD} \u@\h " # username container
PS1+="${FG_BLACK}\w " # directory
PS1+="${FMT_RESET}${FG_LIGHT_GRAY}"
PS1+="\$(git branch 2> /dev/null | grep '^*' | colrm 1 2 | xargs -I BRANCH echo -n \"" # check if git branch exists
PS1+="\$(parse_git_bg) " # yellow = uncommitted changes, green = clean
PS1+="${FG_BLACK}${FMT_BOLD} BRANCH " # current git branch
PS1+="${FMT_RESET}\$(parse_git_fg)\")\n"
PS1+="${FG_TELIA}╰ " # end arrow to prompt
PS1+="${FG_TELIA}\\$  " # prompt char
PS1+="${FMT_RESET}"
export PS1
