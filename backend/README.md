# Backend API

Sinatra ベースの RESTful API です。

## セットアップ

```bash
bundle install
```

## 起動

```bash
bundle exec rackup config.ru
```

デフォルトで `http://localhost:9292` で起動します。

## API エンドポイント

- `GET /api/v1/reservations` - 予約一覧取得
- `POST /api/v1/reservations` - 予約作成
- `DELETE /api/v1/reservations/:id` - 予約キャンセル
- `GET /health` - ヘルスチェック

## テスト

```bash
bundle exec rspec
```

## 設計ポイント

- Sinatra を使用した軽量な API サーバー
- CORS 設定でフロントエンドからのアクセスを許可
- JSON API 形式でのレスポンス
- エラーハンドリングとバリデーション
- RSpec によるテストカバレッジ

