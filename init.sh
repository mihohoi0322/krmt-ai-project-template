#!/usr/bin/env bash
set -euo pipefail

# ========================================
# Usage: ./init.sh <project-name>
# ========================================

PROJECT_NAME="${1:?❌ Usage: ./init.sh <project-name>}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo ""
echo "🚀 プロジェクト '${PROJECT_NAME}' を作成します"
echo "   AI Agent: Claude Code"
echo "   Editor:   VS Code + GitHub Copilot"
echo ""

# ----------------------------------------
# 0. 前提条件チェック
# ----------------------------------------
echo "🔍 前提条件を確認中..."

missing=()
command -v git    >/dev/null 2>&1 || missing+=("git")
command -v uv     >/dev/null 2>&1 || missing+=("uv")
command -v specify >/dev/null 2>&1 || missing+=("specify-cli (uv tool install specify-cli --from git+https://github.com/github/spec-kit.git)")
command -v curl   >/dev/null 2>&1 || missing+=("curl")

if [ ${#missing[@]} -ne 0 ]; then
    echo "❌ 以下のツールがインストールされていません:"
    for tool in "${missing[@]}"; do
        echo "   - ${tool}"
    done
    exit 1
fi
echo "   ✅ すべての前提条件を確認しました"

# ----------------------------------------
# 1. Spec Kit でプロジェクトを初期化
# ----------------------------------------
echo ""
echo "📦 Spec Kit を初期化中..."
specify init "${PROJECT_NAME}" --ai claude

cd "${PROJECT_NAME}"

# ----------------------------------------
# 2. skeleton/ の中身をプロジェクトにコピー
# ----------------------------------------
echo ""
echo "📁 Claude Code / VS Code / Copilot 設定を配置中..."
cp -r "${SCRIPT_DIR}/skeleton/." .

# ----------------------------------------
# 3. awesome-copilot から suggest プロンプトをダウンロード
# ----------------------------------------
echo ""
echo "⬇️  awesome-copilot suggest プロンプトをダウンロード中..."

AWESOME_BASE="https://raw.githubusercontent.com/github/awesome-copilot/main/prompts"
PROMPTS_DIR=".github/prompts"
mkdir -p "${PROMPTS_DIR}"

SUGGEST_FILES=(
    "suggest-awesome-github-copilot-prompts.prompt.md"
    "suggest-awesome-github-copilot-instructions.prompt.md"
    "suggest-awesome-github-copilot-collections.prompt.md"
    "suggest-awesome-github-copilot-agents.prompt.md"
    "suggest-awesome-github-copilot-chatmodes.prompt.md"
)

for file in "${SUGGEST_FILES[@]}"; do
    echo "   ⬇️  ${file}"
    if ! curl -fsSL "${AWESOME_BASE}/${file}" -o "${PROMPTS_DIR}/${file}"; then
        echo "   ⚠️  ダウンロード失敗: ${file} (スキップします)"
    fi
done

echo "   ✅ suggest プロンプトのダウンロード完了"

# ----------------------------------------
# 4. constitution.md をカスタム版で上書き
# ----------------------------------------
echo ""
echo "✏️  constitution.md をカスタム版で上書き中..."
mkdir -p .specify/memory
cp "${SCRIPT_DIR}/overrides/.specify/memory/constitution.md" \
   .specify/memory/constitution.md

# ----------------------------------------
# 5. プロジェクト名を埋め込み
# ----------------------------------------
echo ""
echo "🔄 プロジェクト名を埋め込み中..."

if [[ "$(uname)" == "Darwin" ]]; then
    find . -name "*.md" -not -path "./.git/*" \
        -exec sed -i '' "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" {} +
    find . -name "*.json" -not -path "./.git/*" -not -path "./node_modules/*" \
        -exec sed -i '' "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" {} +
else
    find . -name "*.md" -not -path "./.git/*" \
        -exec sed -i "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" {} +
    find . -name "*.json" -not -path "./.git/*" -not -path "./node_modules/*" \
        -exec sed -i "s/{{PROJECT_NAME}}/${PROJECT_NAME}/g" {} +
fi

# ----------------------------------------
# 6. Git コミット
# ----------------------------------------
echo ""
echo "📝 Git にコミット中..."
if [ ! -d .git ]; then
    echo "   🔧 Git リポジトリを初期化中..."
    git init
fi
git add -A
git commit -m "chore: initialize ${PROJECT_NAME} with Spec Kit + Claude Code + Copilot"

# ----------------------------------------
# 完了
# ----------------------------------------
echo ""
echo "============================================"
echo "✅ プロジェクト '${PROJECT_NAME}' の作成が完了しました！"
echo "============================================"
echo ""
echo "次のステップ:"
echo "  cd ${PROJECT_NAME}"
echo "  code .                          # VS Code で開く"
echo "  claude                          # Claude Code を起動"
echo ""
echo "Spec-Driven Development ワークフロー:"
echo "  /speckit.constitution           # 原則を確認・調整"
echo "  /speckit.specify                # 機能仕様を記述"
echo "  /speckit.clarify                # 仕様の曖昧さ解消"
echo "  /speckit.plan                   # 技術設計"
echo "  /speckit.tasks                  # タスク分解"
echo "  /speckit.analyze                # 整合性チェック"
echo "  /speckit.implement              # 実装"
echo ""
echo "awesome-copilot suggest プロンプト (VS Code Copilot Chat から実行):"
echo "  /suggest-awesome-github-copilot-prompts"
echo "  /suggest-awesome-github-copilot-instructions"
echo "  /suggest-awesome-github-copilot-collections"
echo "  /suggest-awesome-github-copilot-agents"
echo "  /suggest-awesome-github-copilot-chatmodes"
echo ""
