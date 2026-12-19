autoload -U colors && colors
setopt PROMPT_SUBST

COL_BLACK="black"
COL_MAGENTA="magenta"
COL_BLUE="blue"
COL_GREEN="green"
COL_RED="red"
COL_PINK=225

SEP_LEFT=""
SEP_RIGHT=""

prompt_segment() {
    local bg=$1
    local fg=$2
    local text=$3
    local bg_next=${4:-none}

    if [[ -z "$text" ]]; then
        if [[ $bg_next != "none" ]]; then
            printf "%s" "%K{$bg_next}%F{$bg}${SEP_RIGHT}%f%k"
        fi
        return
    fi

    if [[ $bg_next == "none" ]]; then
        printf "%s" "%F{$bg}%K{$bg}%F{$fg} ${text} %k%F{$bg}${SEP_RIGHT}%f"
    else
        printf "%s" "%F{$bg}%K{$bg}%F{$fg} ${text} %k%K{$bg_next}%F{$bg}${SEP_RIGHT}%f%k"
    fi
}

prompt_os_user() {
    local icon
    if [[ $(uname -s) == "Darwin" ]]; then
        icon=" "
    else 
        icon=" "
    fi

    prompt_segment $COL_MAGENTA $COL_BLACK "$icon %n" $COL_BLUE
}

prompt_dir() {
    prompt_segment $COL_BLUE $COL_BLACK "%~" $COL_GREEN
}

prompt_git() {
    local branch="$(git branch --show-current 2>/dev/null)"
    prompt_segment $COL_GREEN $COL_BLACK "${branch:+  $branch}" $COL_RED
}

prompt_lang() {
    local lang=""
    local icon=""

    typeset -A langs icons
    langs=(
        '*.c'      'C'
        '*.cpp'    'C++'
        '*.cc'     'C++'
        '*.hpp'    'C++'
        '*.sh'     'Shell'
        '*.py'     'Python'
        '*.lua'    'Lua'
        '*.java'   'Java'
    )
    icons=(
        'C'      ''
        'C++'    ''
        'Shell'  ''
        'Python' ''
        'Lua'    '󰢱'
        'Java'   ''
    )

    for pattern langname in ${(kv)langs}; do
        if [[ -n ${(f)"$(print -l $~pattern(N) 2>/dev/null)"} ]]; then
            lang=$langname
            icon=${icons[$lang]}
            break
        fi
    done

    if [[ -n $lang ]]; then
        prompt_segment $COL_RED $COL_BLACK "$icon $lang" $COL_PINK
    else
        prompt_segment $COL_RED $COL_BLACK "" $COL_PINK
    fi
}

prompt_time() {
    prompt_segment $COL_PINK $COL_BLACK "%D{%R}"
}

prompt_status() {
    printf "%s" "%(?..%F{red} %?)"
}

precmd() {
    PS1=$'\n'%F{magenta}$SEP_LEFT%f"$(
        prompt_os_user
        prompt_dir
        prompt_git
        prompt_lang
        prompt_time
        )$(prompt_status) "
}
