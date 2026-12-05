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
  複数の Pull Request を union ブランチ / union PR の下にまとめる。
  元の PR は閉じずに向き先（base）を union ブランチへ付け替えるので、各 PR を union へマージしていき、最後に union PR を base へマージする

```sh
gh-union union --dry-run 91 94 95   # 何をするかだけ表示する
gh-union union 91 94 95             # union/91-94-95 と union PR「すべてのPRs #91 #94 #95」を作り、3 本の向き先を付け替える
gh-union union -t "#93 まとめ" 91 94  # タイトルを指定する
gh-union sync 96                    # 元の PR の今の中身を union ブランチへ取り込む（元の PR を直したら呼ぶ）
gh-union status 96                  # sync していない PR があれば警告する（union PR をマージする前に）
gh-union parge 96                   # 元に戻す（向き先を戻し、union PR を閉じて union ブランチを消す）
```

- union ブランチは base の上に空コミットを 1 つ置いて作る（GitHub は差分の無い PR を作れないため）。今のチェックアウトには触らない
- 元の向き先は union PR の本文に `<!-- gh-union: main 91:main 94:main -->` として残し、`parge` はそれを読んで戻す（手元に状態を持たない）
- 向き先が base 以外の PR（積み重ねた PR）は付け替えない。土台の PR が union にマージされると GitHub が付け替える
- `sync` は元の PR の今のブランチを union ブランチへマージして push する（一時的な worktree の中で行う。競合したら何も push しない）。取り込んだ元の PR は GitHub がマージ済みとして閉じるが、閉じた後の push も次の `sync` で取り込む。`-u` で base の最新も取り込む
- `sync` は自動では走らない。`status` が「元の PR の今の中身が union ブランチに入っているか」を見て、入っていなければ警告して終了コード 1 を返す
- 元の PR が閉じる issue（`Closes #N`）は union PR の本文に引き継ぐ
- `parge` は union へマージ済みの PR があると止まる（union ブランチを消すとその変更が base に届かないため。`-f` で続行）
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
