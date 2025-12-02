# Reservation Tool - Full Stack Application

フロントエンド（React）とバックエンド（Ruby API）を分離した予約管理システムです。  
小さなサンプルアプリですが、疎結合な設計とテストしやすさを意識した構成になっています。

## アーキテクチャ概要

```
ruby_reservetool_next/
├── backend/          # Ruby API (Sinatra)
│   ├── app.rb       # HTTP エンドポイント定義（薄いレイヤ）
│   ├── lib/
│   │   └── reservation_tool/
│   │       ├── reservation.rb      # 予約エンティティ
│   │       ├── repository.rb       # リポジトリ（インターフェース & メモリ実装）
│   │       ├── params.rb           # パラメータ DSL（メタプロ）
│   │       └── service.rb          # 予約ユースケース（アプリケーションサービス）
│   ├── Gemfile      # 依存関係
│   └── spec/        # RSpec テスト
├── frontend/         # React アプリケーション
│   ├── src/
│   │   ├── api/                 # API クライアント
│   │   ├── hooks/               # カスタムフック（useReservations など）
│   │   ├── components/          # UI コンポーネント
│   │   └── types/               # 型定義
│   ├── package.json # 依存関係
│   └── public/      # 静的ファイル
└── README.md        # このファイル
```

## 技術スタック

### バックエンド
- **Sinatra**: 軽量な Ruby Web フレームワーク
- **Rack**: Web サーバーインターフェース
- **JSON API**: RESTful API 設計
- **RSpec**: テストフレームワーク

### フロントエンド
- **React 18**: UI ライブラリ
- **TypeScript**: 型安全性
- **Vite**: 高速なビルドツール
- **React Router**: ルーティング
- **Axios**: HTTP クライアント

## 起動方法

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

## 使い方（ブラウザからの操作）

1. バックエンドを起動
2. フロントエンドを起動
3. ブラウザで `http://localhost:5173` にアクセス
4. 一覧画面から「新規予約」を押して予約を作成
5. 一覧の「キャンセル」ボタンから予約をキャンセル

## API エンドポイント

- `GET /api/v1/reservations` - 予約一覧取得
- `POST /api/v1/reservations` - 予約作成
- `DELETE /api/v1/reservations/:id` - 予約キャンセル

詳しいリクエスト/レスポンス例やエラーメッセージは `backend/README.md` を参照してください。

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

## このプロジェクトで学べること

- **分離アーキテクチャ**
  - フロントエンドとバックエンドが完全に分離されており、
    それぞれ独立して開発・デプロイできます。
- **疎結合なバックエンド設計**
  - HTTP レイヤ（Sinatra）とドメインロジック（ReservationTool 名前空間）を分離し、
    リポジトリやサービスを差し替えやすくしています。
- **メタプログラミングの活用**
  - `ReservationParams` の `required_attributes` DSL により、
    必須項目とラベルを宣言的に定義し、動的にアクセサメソッドを生成しています。
- **型安全なフロントエンド**
  - TypeScript による型定義と、カスタムフックによる状態管理で、
    UI とデータ取得処理の結合度を下げています。

