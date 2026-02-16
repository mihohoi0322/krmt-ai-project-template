# {{PROJECT_NAME}}

## プロジェクト概要

<!-- ここにプロジェクトの目的・概要を記述してください -->

## 技術スタック

<!-- プロジェクトに合わせて編集してください -->

- クラウド: Azure (AKS, Container Apps, AI Foundry)
- IaC: Bicep
- CI/CD: GitHub Actions / Azure DevOps
- コンテナ: Docker, Kubernetes

## コーディング規約

- 日本語コメント可、変数名・関数名は英語
- エラーハンドリングは明示的に行う
- テストカバレッジ 80% 以上を目標
- シークレットをハードコードしない（Azure Key Vault を使用）

## Spec-Driven Development

このプロジェクトは Spec-Driven Development を採用しています。

- 仕様: `.specify/specs/` 配下
- 原則: `.specify/memory/constitution.md`
- テンプレート: `.specify/templates/`

仕様を変更する場合は、コードを直接変更する前に仕様ドキュメントを先に更新してください。

## ディレクトリ構成

```
.specify/          — Spec Kit ワークスペース
.claude/           — Claude Code 設定・カスタムコマンド
.github/           — GitHub / Copilot 設定
.vscode/           — VS Code ワークスペース設定
```

## よく使うコマンド

```bash
# Spec Kit ワークフロー
/speckit.constitution     # 原則策定
/speckit.specify          # 機能仕様
/speckit.clarify          # 仕様明確化
/speckit.plan             # 技術設計
/speckit.tasks            # タスク分解
/speckit.analyze          # 整合性チェック
/speckit.implement        # 実装

# カスタムコマンド
/review <file>            # コードレビュー
/test <file>              # テスト生成
/deploy-check             # デプロイ前チェック
```
