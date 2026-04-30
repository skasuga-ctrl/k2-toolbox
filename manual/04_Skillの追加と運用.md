# 04. Skill の追加と運用

Claude Code の **Skill** は、繰り返し使う作業手順を再利用可能な形にまとめたものです。コンサル中に春日から渡される Skill は、すべて以下の方法で追加できます。

## 1. Skill とは

- 1つの Skill = 1つのフォルダ
- フォルダ内に `SKILL.md`（メタ情報＋手順） + 任意の補助ファイル
- 配置場所: `~/.claude/skills/<skill-name>/`
- 起動方法: `claude` 対話画面で `/<skill-name>` と入力

例えば `~/.claude/skills/blog-draft/SKILL.md` を置けば、`/blog-draft` でその Skill が呼び出されます。

## 2. Skill の追加方法

### 手順

1. ZIP や添付ファイルとして渡された Skill フォルダを **任意の場所に解凍**
2. フォルダごと `~/.claude/skills/` にコピー（または移動）
3. `claude` を再起動（または対話画面内で `/skills` を実行して再読込）

### Windows での例

ZIP を `Downloads/blog-draft.zip` として受け取った場合:

```cmd
cd %USERPROFILE%\Downloads
tar -xf blog-draft.zip
move blog-draft %USERPROFILE%\.claude\skills\
```

または GUI: ZIP を解凍 → エクスプローラで `C:\Users\<あなた>\.claude\skills\` を開いて、解凍したフォルダをドラッグ&ドロップ。

### macOS での例

```bash
cd ~/Downloads
unzip blog-draft.zip
mv blog-draft ~/.claude/skills/
```

または GUI: ZIP を解凍 → Finder で `Cmd + Shift + .` で隠しフォルダを表示 → `~/.claude/skills/` にドラッグ&ドロップ。

### `~/.claude/` フォルダが見えない時

- **Windows**: エクスプローラ上部のアドレスバーに `%USERPROFILE%\.claude` と入力 → Enter
- **macOS**: Finder で `Cmd + Shift + G` →「`~/.claude`」と入力 → Enter

## 3. Skill の確認

`claude` を起動して以下を実行:

```
/skills
```

インストール済み Skill 一覧が表示されます。新しく追加した Skill が表示されていればOK。

## 4. Skill の起動

```
/blog-draft
```

のように、Skill 名の前に `/` をつけて呼び出します。Skill によっては引数を取るものもあります。

```
/blog-draft タイトル: AIと働き方
```

## 5. Skill の削除

不要になった Skill は対応するフォルダを削除するだけでOK:

```bash
rm -rf ~/.claude/skills/blog-draft   # macOS
```

```cmd
rmdir /s /q %USERPROFILE%\.claude\skills\blog-draft   # Windows
```

## 6. Skill の自作

`SKILL.md` の冒頭に YAML フロントマターでメタ情報を書きます:

```markdown
---
name: my-skill
description: ここに何をするSkillか1行で書く
---

# My Skill

## トリガー
ユーザーが「○○」と言ったら...

## 手順
1. ...
2. ...
```

詳細は [Anthropic公式ドキュメント](https://code.claude.com/docs/en/skills) を参照してください。コンサル中にカスタム Skill 作成も伴走可能です。

## 進む先

うまく動かない場合 → [05_トラブルシューティング.md](05_トラブルシューティング.md)
