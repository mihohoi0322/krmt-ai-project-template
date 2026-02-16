# 🚀 Project Template: Spec Kit + Claude Code + GitHub Copilot

Claude Code と VS Code (GitHub Copilot) を組み合わせた Spec-Driven Development のプロジェクトテンプレートです。

## 前提条件

- [Python 3.11+](https://www.python.org/downloads/)
- [uv](https://docs.astral.sh/uv/) (Python パッケージマネージャー)
- [Git](https://git-scm.com/downloads)
- [Spec Kit (specify-cli)](https://github.com/github/spec-kit)
- [Claude Code](https://www.anthropic.com/claude-code)
- [VS Code](https://code.visualstudio.com/) + [GitHub Copilot 拡張](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot)

### Spec Kit のインストール

```bash
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git
```

## 使い方

### 1. テンプレートからリポジトリを作成

GitHub で「Use this template」ボタンをクリックして新しいリポジトリを作成します。

### 2. リポジトリをクローン

```bash
git clone https://github.com/your-username/your-repo-name.git
cd your-repo-name
```

### 3. init スクリプトを実行

```bash
chmod +x init.sh  # 実行権限を付与（必要に応じて）
./init.sh         # プロジェクト名は自動でリポジトリ名から取得
# または
./init.sh my-custom-name  # プロジェクト名を明示的に指定
```

これにより以下が自動で行われます:

1. Spec Kit によるプロジェクト初期化 (`specify init`)
2. Claude Code 設定ファイルの配置 (`CLAUDE.md`, `.claude/`)
3. VS Code / Copilot 設定ファイルの配置 (`.vscode/`, `.github/`)
4. awesome-copilot から suggest プロンプト 5 種のダウンロード
5. カスタム constitution.md の配置
6. プロジェクト名の埋め込みと Git コミット

### 4. 開発開始

```bash
code .                        # VS Code で開く
claude                        # Claude Code を起動
/speckit.constitution         # 原則を確認・調整
/speckit.specify              # 仕様を記述
```

## ディレクトリ構成 (init 後)

```
your-repo/                                 # GitHub Template から作成したリポジトリ
├── CLAUDE.md                              # Claude Code プロジェクト指示
├── .claude/
│   ├── settings.json                      # Claude Code 許可コマンド設定
│   └── commands/                          # Claude Code カスタムコマンド
│       ├── review.md
│       ├── test.md
│       └── deploy-check.md
├── .vscode/
│   ├── settings.json                      # VS Code ワークスペース設定
│   └── extensions.json                    # 推奨拡張機能
├── .github/
│   ├── copilot-instructions.md            # Copilot カスタム指示
│   └── prompts/                           # Copilot カスタムプロンプト
│       ├── review.prompt.md
│       ├── test.prompt.md
│       ├── bicep.prompt.md
│       ├── suggest-awesome-github-copilot-prompts.prompt.md
│       ├── suggest-awesome-github-copilot-instructions.prompt.md
│       ├── suggest-awesome-github-copilot-collections.prompt.md
│       ├── suggest-awesome-github-copilot-agents.prompt.md
│       └── suggest-awesome-github-copilot-chatmodes.prompt.md
├── .specify/                              # Spec Kit ワークスペース
│   ├── memory/
│   │   └── constitution.md                # プロジェクト原則 (カスタム版)
│   ├── scripts/
│   ├── specs/
│   └── templates/
├── .editorconfig
└── .gitignore
```

## カスタマイズ

- `skeleton/CLAUDE.md` — Claude Code に渡すプロジェクトコンテキストを編集
- `skeleton/.github/copilot-instructions.md` — Copilot の全体指示を編集
- `overrides/.specify/memory/constitution.md` — Spec Kit の原則を編集
- `skeleton/.claude/commands/` — Claude Code のカスタムコマンドを追加・変更

## ライセンス

MIT
