# GitHub CLI（gh）まわり

# dotfiles/bin を PATH に足す（gh-union など）。このファイルの場所から求めるので、
# dotfiles をどこに clone しても動く
typeset -U path
path=("${${(%):-%x}:A:h:h}/bin" $path)

# gh-union のサブコマンド補完（compinit 済みのときだけ）
_gh_union() {
  _arguments \
    '1:subcommand:((union\:"union ブランチ・union PR を作り PR の向き先を付け替える" sync\:"元の PR の今の中身を union ブランチへ取り込む" status\:"sync していない PR があれば警告する" parge\:"PR の向き先を戻して union PR を閉じる" help\:"使い方"))' \
    '*::argument:_default'
}
(( $+functions[compdef] )) && compdef _gh_union gh-union
