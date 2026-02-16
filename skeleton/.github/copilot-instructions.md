# Copilot Instructions

## 全般

- このプロジェクトは Spec-Driven Development を採用している
- 仕様は `.specify/specs/` 配下を参照すること
- プロジェクト原則は `.specify/memory/constitution.md` に従うこと

## Azure

- Azure のベストプラクティスに従う
- シークレットをハードコードしない。Azure Key Vault を使用する
- Private Endpoint を優先的に使用する
- Managed Identity を使用し、接続文字列にパスワードを含めない

## Kubernetes / コンテナ

- Kubernetes マニフェストは Kustomize または Helm で管理する
- コンテナイメージは Alpine ベースまたは distroless を優先
- マルチステージビルドを使用してイメージサイズを最小化する

## IaC

- Bicep テンプレートにはすべてのパラメータに `@description` を付ける
- リソース名にはプレフィックス規則を適用する
- タグ付けポリシーに準拠すること

## コード品質

- テストコードを必ず含める
- エラーハンドリングを明示的に行う
- 日本語コメント可、変数名・関数名は英語
