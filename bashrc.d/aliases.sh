#!/usr/bin/env bash
alias bha='history -a'
# shellcheck disable=SC2148
alias do_prune_everything='docker system prune -a'

# alias fzcod='code -n $(find ~ -maxdepth 1 -type d 2>/dev/null | fzf)'
# alias fzcof='code -n $(find . -type f 2>/dev/null  | fzf)'
# alias fzged='gedit $(find ~ -maxdepth 1 -type d 2>/dev/null | fzf)'
# alias fzgef='gedit $(find . -type f 2>/dev/null  | fzf)'

alias cdh='cd $(find ~ -maxdepth 1 -type d | fzf)'
alias cdp='cd $(find ~/projects -maxdepth 1 -type d | fzf) && safe_git_pull.sh'
alias zdp='z $(find ~/projects -maxdepth 1 -type d | fzf) && safe_git_pull.sh'
alias cdpp='cd ~/projects'
alias cdd='cd ~/Downloads'
alias cdnv='cd ~/.config/nvim/'
# ~/go/... is a part of the deprecated GOPATH config superceded by go modules
# https://insujang.github.io/2020-04-04/go-modules/
# alias cdp='cd $(find ~/projects ~/go/src -maxdepth 2 -type d | fzf)'
alias vim='nv'
# use vscode in current directory
alias vcc='code -n .'
# open project in vscode using fzf
alias vcp='code -n $(find ~/projects -maxdepth 2 -type d | fzf)'
# aws account aliases
alias aws_claude='export AWS_PROFILE=claude-code && aws sso login --sso-session imprivata'
alias aws_claude_admin='export AWS_PROFILE=claude-admin && aws sso login --sso-session imprivata'
alias aws_sandbox='export AWS_PROFILE=sandbox && aws sso login --sso-session imprivata'
alias aws_imprivata-nmarks='export AWS_PROFILE=imprivata-nmarks'
alias aws_imprivata_it='export AWS_PROFILE=ImprivataIT-749607070042'
alias aws_impr-it='export AWS_PROFILE=impr-it'
alias aws_mp-mgmt='export AWS_PROFILE=mp-mgmt && aws sso login --sso-session mantlepulse'
alias aws_mp-workload='export AWS_PROFILE=mp-workload && aws sso login --sso-session mantlepulse'
alias aws_imprivata-sandbox='export AWS_PROFILE=imprivata-sandbox && aws sso login --sso-session imprivata'
alias aws_marketplace='export AWS_PROFILE=AWSMarketplace && aws sso login --sso-session imprivata'
alias aws_beta_claude='export AWS_PROFILE=beta-claude-code && aws sso login --sso-session imprivata'
alias aws_claude_power='export AWS_PROFILE=claude-power && aws sso login --sso-session imprivata'
alias aws_pmm_claude='export AWS_PROFILE=pmm-claude && aws sso login --sso-session imprivata'
alias aws_beta_claude_power='export AWS_PROFILE=beta-claude-power && aws sso login --sso-session imprivata'
alias aws_devops-tools='export AWS_PROFILE=devops-tools && aws sso login --sso-session imprivata'
alias aws_standard_claude='export AWS_PROFILE=claude-standard && aws sso login --sso-session imprivata'
alias aws_platform-dev='export AWS_PROFILE=i-platform-dev && aws sso login --sso-session imprivata'
alias aws_production='export AWS_PROFILE=production && aws sso login --sso-session imprivata'
alias aws_pcm='export AWS_PROFILE=pcm_sandbox && aws sso login --sso-session imprivata'
alias aws_itdr-dev='export AWS_PROFILE=itdr-dev && aws sso login --sso-session imprivata'
alias aws_bedrock_dev='export AWS_PROFILE=bedrock-dev && aws sso login --sso-session imprivata'
alias aws_bedrock_prod='export AWS_PROFILE=bedrock-prod && aws sso login --sso-session imprivata'
alias aws_csva='export AWS_PROFILE=customersupport-va'
alias aws_nonprod_archive='export AWS_PROFILE=nonprod-archive && aws sso login --sso-session nonprod-imprivata'
alias aws_nonprod_audit='export AWS_PROFILE=nonprod-audit && aws sso login --sso-session nonprod-imprivata'
alias aws_nonprod_root='export AWS_PROFILE=nonprod-root && aws sso login --sso-session nonprod-imprivata'
alias aws_nonprod_mam='export AWS_PROFILE=nonprod-mam && aws sso login --sso-session nonprod-imprivata'
alias aws_prod_archive='export AWS_PROFILE=prod-archive && aws sso login --sso-session imprivata'
alias aws_prod_audit='export AWS_PROFILE=prod-audit && aws sso login --sso-session imprivata'
alias aws_prod_root='export AWS_PROFILE=prod-root && aws sso login --sso-session imprivata'
alias aws_digicert_epcs='export AWS_PROFILE=digicert_epcs && aws sso login --sso-session imprivata'
alias aws_iid_js_bundle='export AWS_PROFILE=iid-js-bundle && aws sso login --sso-session imprivata'
alias aws_prod_eam_ami='export AWS_PROFILE=prod-eam-ami && aws sso login --sso-session imprivata'
alias aws_tech_pubs_sso='export AWS_PROFILE=tech-pubs-sso && aws sso login --sso-session imprivata'
alias aws_bi_test='export AWS_PROFILE=bi-test-538263340534 && aws sso login --sso-session imprivata'
alias aws_bi_prod='export AWS_PROFILE=bi-prod-882805240806 && aws sso login --sso-session imprivata'
alias aws_whoami='aws sts get-caller-identity'
alias aws_login='aws sso login'
alias pvmkvenv='python -m venv .venv'
alias obs_studio='flatpak run com.obsproject.Studio > /dev/null 2>&1 &'
alias pvact='. ./.venv/bin/activate'
alias pvdeac='deactivate'
alias jupyter='docker run --rm -p 8888:8888 jupyter/datascience-notebook:latest'
alias display_reset='xrandr -s 0'
alias cc_cdk='cookiecutter gh:natemarks/cookiecutter-cdk'
alias cc_go='cookiecutter gh:natemarks/cookiecutter-golang'
alias cc_py='cookiecutter gh:natemarks/cookiecutter-python'
alias txt_by_modified='find . -type f -maxdepth 1 -name "*.txt" -printf "%T@ %Tc %p\n" | sort -n'
#print the unique file extensions in the current directory
alias extensions="find . -type f -maxdepth 1 | sed -n 's/..*\.//p' | sort -u"
alias ff="yazi"
alias pkzoom="pkill zoom"

# hali + fzf pickers, from hali's docs/how-to/fzf.md (requires hali, fzf, jq)
# Each takes extra `hali find` filters, e.g. --type How-to, --stale, --tag postgres
# In the picker, Shift-Tab marks an entry; Enter takes every marked one
# Pick Resources. Prints NUL-separated records: id <tab> title <tab> path
_hali_pick() {
    hali find --limit 100000 --json --fields id,title,path "$@" |
        jq -j '.results[] | "\(.id)\t\(.title)\t\(.path)\u0000"' |
        fzf --read0 --print0 --multi --delimiter '\t' --with-nth 2,3
}

# Open the picked files in your editor
hopen() {
    local path
    local -a paths=()
    while IFS=$'\t' read -r -d '' _ _ path; do paths+=("$path"); done < <(_hali_pick "$@")
    ((${#paths[@]})) && "${EDITOR:-nvim}" "${paths[@]}"
}

# Run a hali command once per picked Resource, with its id added at the end
_hali_each() {
    local -a cmd=() filters=() ids=()
    local id
    while (($#)) && [[ $1 != -- ]]; do cmd+=("$1"); shift; done
    shift
    filters=("$@")
    while IFS=$'\t' read -r -d '' id _; do ids+=("$id"); done < <(_hali_pick "${filters[@]}")
    # A plain loop, not xargs: hali can still ask you to confirm
    for id in "${ids[@]}"; do hali "${cmd[@]}" "$id"; done
}

hshow() { _hali_each show -- "$@"; }
htag() { local c=$1; shift; _hali_each edit --add-tag "$c" -- "$@"; }
huntag() { local c=$1; shift; _hali_each edit --remove-tag "$c" -- "$@"; }
hrefresh() { _hali_each refresh -- "$@"; }
hforget() { _hali_each forget -- "$@"; }

# Pick a Concept by label or synonym, then open what is tagged with it or with a narrower one
htopic() {
    local id
    id=$(hali concept list --limit 100000 --json |
        jq -r '.results[] | [.id, .label, (.alt_labels | join(", "))] | @tsv' |
        fzf --delimiter '\t' --with-nth 2.. | cut -f1)
    [[ -n $id ]] && hopen --tag="$id"
}

# Pick one Resource, then open the ones related to it
hrelated() {
    local id
    id=$(hali find --limit 100000 | fzf --delimiter '\t' --with-nth 2,3 | cut -f1)
    [[ -n $id ]] && hopen --related-to "$id"
}
