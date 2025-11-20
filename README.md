# Reservation Tool - Full Stack Application

フロントエンド（React）とバックエンド（Ruby API）を分離した予約管理システムです。

## アーキテクチャ

```
ruby_reservetool_next/
├── backend/          # Ruby API (Sinatra)
│   ├── app.rb       # メインアプリケーション
│   ├── Gemfile      # 依存関係
│   └── spec/        # テスト
├── frontend/         # React アプリケーション
│   ├── src/         # ソースコード
│   ├── package.json # 依存関係
│   └── public/      # 静的ファイル
└── README.md        # このファイル
```

## 技術スタック

### バックエンド
- **Sinatra**: 軽量なRuby Webフレームワーク
- **Rack**: Webサーバーインターフェース
- **JSON API**: RESTful API設計
- **RSpec**: テストフレームワーク

### フロントエンド
- **React 18**: UIライブラリ
- **TypeScript**: 型安全性
- **Vite**: 高速なビルドツール
- **React Router**: ルーティング
- **Axios**: HTTPクライアント

## セットアップ

### バックエンド

```bash
cd backend
bundle install
bundle exec rackup config.ru
```

デフォルトで `http://localhost:9292` で起動します。

### フロントエンド

```bash
cd frontend
npm install
npm run dev
```

デフォルトで `http://localhost:5173` で起動します。

## 使い方

1. バックエンドを起動
2. フロントエンドを起動
3. ブラウザで `http://localhost:5173` にアクセス

## API エンドポイント

- `GET /api/v1/reservations` - 予約一覧取得
- `POST /api/v1/reservations` - 予約作成
- `DELETE /api/v1/reservations/:id` - 予約キャンセル

## テスト

### バックエンド

```bash
cd backend
bundle exec rspec
```

### フロントエンド

```bash
cd frontend
npm test
```

## バージョンアップの観点

- **分離アーキテクチャ**: フロントエンドとバックエンドの明確な分離
- **RESTful API設計**: 標準的なAPI設計パターン
- **型安全性**: TypeScriptによる型チェック
- **テストカバレッジ**: バックエンドとフロントエンドの両方にテスト
- **モダンなUI**: React Hooks、コンポーネント設計
- **CORS設定**: クロスオリジンリクエストの適切な処理



