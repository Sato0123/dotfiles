# GitHub CLI（gh）まわり

# dotfiles/bin を PATH に足す（gh-union など）。このファイルの場所から求めるので、
# dotfiles をどこに clone しても動く
typeset -U path
path=("${${(%):-%x}:A:h:h}/bin" $path)

# gh-union のサブコマンド補完（compinit 済みのときだけ）
_gh_union() {
  _arguments \
    '1:subcommand:((create\:"PR を合成した PR を作る" merge\:"合成 PR をマージして元の PR を閉じる" close\:"マージ済みの合成 PR の元の PR を閉じる" help\:"使い方"))' \
    '*::argument:_default'
}
(( $+functions[compdef] )) && compdef _gh_union gh-union
