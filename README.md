# dotfiles

[Sato0123](https://github.com/Sato0123) の設定ファイル置き場。

## インストール

```sh
git clone git@github.com:Sato0123/dotfiles.git ~/dotfiles
~/dotfiles/install.sh          # すべて入れる（zsh, vim, lazyvim）
~/dotfiles/install.sh zsh      # zsh だけ入れる
~/dotfiles/install.sh vim      # vim だけ入れる
~/dotfiles/install.sh lazyvim  # lazyvim だけ入れる
```

何度実行しても同じ結果になります。`~/.zshrc` / `~/.vimrc` / `~/.config/nvim/init.lua` のうち、マーカー行で挟まれた部分だけを書き換えます。

| 対象 | 書き換えるファイル | マーカー |
| --- | --- | --- |
| zsh | `~/.zshrc` | `#### Sato0123 ####` |
| vim | `~/.vimrc` | `"""" Sato0123 """"` |
| lazyvim | `~/.config/nvim/init.lua` | `-------- Sato0123 --------` |

リポジトリの場所を移したときや、`zsh/` `vim/` にファイルを足したときは、もう一度実行してください。

## アンインストール

```sh
~/dotfiles/uninstall.sh        # すべて外す
~/dotfiles/uninstall.sh zsh    # zsh だけ外す
~/dotfiles/uninstall.sh vim    # vim だけ外す
~/dotfiles/uninstall.sh lazyvim  # lazyvim だけ外す
```

マーカーで挟まれた部分を削除します。それ以外の行には触りません。

## zsh/

`zsh/*.zsh` を `~/.zshrc` から読み込みます。

### bases.zsh
  必要なコア機能

Requirements
- neovim
- lazygit
- lazydocker
- docker
- docker compose
- git

### utils.zsh
  あると嬉しい道具箱

Requirements
- tac
- fzf
- ffmpeg

### gh.zsh
  GitHub CLI まわり。`bin/` を PATH に足し、`gh-union` の補完を登録する

Requirements
- gh（`gh auth login` 済み）
- git

## bin/

`zsh/gh.zsh` が PATH に足すので、`install.sh zsh` のあとはどこからでも呼べます。

### gh-union
  複数の Pull Request を 1 本の「合成 PR」にまとめ、マージしたら元の PR を閉じる。
  GitHub の `Closes #N` は issue しか閉じないので、元の PR を閉じる仕事をこのコマンドが持つ

```sh
gh-union create --dry-run 91 94 95   # 競合なくまとめられるかだけ見る
gh-union create 91 94 95             # union/91-94-95 を push して合成 PR を出す
gh-union merge 96 --squash           # 合成 PR をマージし、#91 #94 #95 を閉じる
gh-union close 96                    # Web でマージしたときは、あとからこれで閉じる
```

- 指定した順に base（既定はリポジトリの既定ブランチ）へマージする。積み重ねた PR なら早送りで済み、コミットはそのまま残る
- 元の PR が閉じる issue（`Closes #N`）は合成 PR の本文に引き継ぐので、マージで issue も閉じる
- どの PR をまとめたかは合成 PR の本文に `<!-- gh-union: 91 94 95 -->` として残し、`merge` / `close` はそれを読む（手元に状態を持たない）
- マージ作業は一時的な `git worktree` の中で行うので、今のチェックアウトや未コミットの変更には触らない
- オプションは `gh-union help`

## vim/

`vim/*.vim` を `~/.vimrc` から読み込みます。

### base.vim
  基本設定（行番号・検索ハイライトなど）とキーマップ

| モード | キー | 動作 |
| --- | --- | --- |
| 挿入 | `jk` | ノーマルモードに戻る |
| ノーマル | `QQ` | 保存せずに閉じる（`:q!`） |
| ビジュアル | `s` | 選択範囲内で置換（`:s/\%V`） |

## lazyvim/

[LazyVim](https://github.com/LazyVim/LazyVim) の設定です。`~/.config/nvim/init.lua` から `lazyvim/` を runtimepath に追加し、`config.lazy` を読み込みます。

Requirements
- neovim
- git

### lua/config/
  オプション・キーマップなど

| モード | キー | 動作 |
| --- | --- | --- |
| 挿入 | `jk` | ノーマルモードに戻る |
| ノーマル | `Y` | 行末までヤンク（`y$`） |
| ノーマル | `QQ` | 保存せずに閉じる（`:q!`） |
| ノーマル | `<C-j>` / `<C-k>` | 次 / 前のバッファへ |
| ノーマル | `<C-b>` | バッファを閉じる |
| ノーマル | `<C-/>` | 行コメントの切り替え |
| ノーマル | `<leader>doc` | docstring を生成（neogen） |
| ノーマル | `<leader>gb` | 行ごとの git blame 表示を切り替え |
| ノーマル / ビジュアル | `x` / `X` | レジスタに残さず削除 |

### lua/plugins/lang/
  言語ごとの LSP・フォーマッタ

| 言語 | 設定 |
| --- | --- |
| C | clangd（フォーマットは無効） |
| HTML | html, emmet_language_server, tailwindcss |
| Python | ruff（lint・format・import 整理）, pyright（型チェックのみ） |
