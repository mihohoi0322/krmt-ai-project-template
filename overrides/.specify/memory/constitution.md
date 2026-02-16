# Project Constitution — {{PROJECT_NAME}}

## Core Principles

### 1. Azure ファースト

- Azure のマネージドサービスを優先的に採用する
- コンテナベースのデプロイを前提とする（AKS / Container Apps）
- IaC はすべて Bicep でコード管理する。手動変更は禁止

### 2. セキュリティバイデザイン

- シークレットは Azure Key Vault で管理する
- 認証は Microsoft Entra ID を使用する
- ネットワークは Private Endpoint を優先する
- Managed Identity を使用し、接続文字列にパスワードを含めない

### 3. 可観測性

- すべてのサービスに構造化ログを実装する
- メトリクスとトレースを Azure Monitor / Application Insights に送信する
- ヘルスチェックエンドポイントを必ず実装する

### 4. シンプルさの優先

- 過剰な抽象化を避ける
- 必要になるまで複雑さを追加しない (YAGNI)
- 外部ライブラリの追加は慎重に判断する

## Testing Standards

- ユニットテスト: ビジネスロジックのカバレッジ 80% 以上
- 統合テスト: API エンドポイントは必ず統合テストを書く
- E2E テスト: 主要なユーザーフローをカバー
- テストは CI パイプラインで自動実行する

## Code Quality

- PR は必ずレビューを経てマージする
- リンター・フォーマッターを CI で強制する
- ドキュメントはコードと一緒に更新する

## Architecture Decision Records

重要な技術的判断は ADR (Architecture Decision Record) として記録する。
判断の理由と却下した選択肢も含めること。

---

*このドキュメントはプロジェクトの進行に応じて更新してください。*
*更新時は日付と変更内容を Amendment として追記してください。*

## Amendments

<!-- 例:
### 2025-01-15: データベース選定
- PostgreSQL を採用。理由: ...
- 却下: CosmosDB（コスト面で不適合）
-->
