# Backend API

Sinatra ベースの RESTful API です。  
このディレクトリは「予約ドメインのロジック」と「HTTP API」を疎結合に保つことを目指しています。

## セットアップ

```bash
bundle install
```

## 起動

```bash
bundle exec rackup config.ru
```

デフォルトで `http://localhost:9292` で起動します。

## 主なエンドポイント

- `GET /api/v1/reservations` - 予約一覧取得
- `POST /api/v1/reservations` - 予約作成
- `DELETE /api/v1/reservations/:id` - 予約キャンセル
- `GET /health` - ヘルスチェック

### リクエスト例（予約作成）

```bash
curl -X POST http://localhost:9292/api/v1/reservations \
  -H "Content-Type: application/json" \
  -d '{
    "user_name": "山田太郎",
    "resource_name": "Room-A",
    "starts_at": "2025-01-02T09:00:00Z",
    "ends_at": "2025-01-02T10:00:00Z"
  }'
```

### レスポンス例（成功）

```json
{
  "id": "RES-0001",
  "user_name": "山田太郎",
  "resource_name": "Room-A",
  "starts_at": "2025-01-02T09:00:00Z",
  "ends_at": "2025-01-02T10:00:00Z",
  "status": "booked"
}
```

### よくあるエラーレスポンス

- 必須項目が欠けている場合（例: `user_name` が空）

```json
{ "error": "利用者名は必須です" }
```

- 日付形式が不正な場合

```json
{ "error": "日付の形式が正しくありません: ..." }
```

- 既存予約と時間帯が重複している場合

```json
{ "error": "既存の予約と時間が重複しています" }
```

## テスト

```bash
bundle exec rspec
```

## 設計ポイント

- **疎結合な構成**
  - `ReservationAPI`（Sinatra）は HTTP レイヤのみに責務を絞り、
  - `ReservationTool::ReservationService` がユースケース（予約作成・キャンセル）を担当します。
- **リポジトリパターン**
  - `ReservationTool::ReservationRepository` をインターフェースとし、
  - `InMemoryReservationRepository` でメモリ上の実装を提供しています。
  - 将来的に DB バックエンドに差し替えたい場合は、このクラスを差し替えるだけで済みます。
- **メタプログラミングによるパラメータ DSL**
  - `ReservationParams` では `required_attributes` という DSL を用いて、
    必須項目と日本語ラベルを宣言的に定義しています。
  - `define_method` により、宣言に応じたアクセサメソッド（`user_name` など）が自動生成されます。
  - バリデーションロジックは 1 か所でまとめて実行されるため、項目が増えてもメンテナンスしやすくなっています。
- **RSpec によるテストカバレッジ**
  - Rack::Test を用いて HTTP レベルでの動作を検証しています。
  - 各テストケースごとにリポジトリとサービスを差し替えることで、副作用を避けています。


