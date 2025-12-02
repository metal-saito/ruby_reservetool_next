# Frontend Application

React + TypeScript で構築された予約管理システムのフロントエンドです。  
予約一覧画面と新規予約画面の 2 画面で構成されています。

## セットアップ

```bash
npm install
```

## 開発サーバー起動

```bash
npm run dev
```

デフォルトで `http://localhost:5173` で起動します。

## ビルド

```bash
npm run build
```

## プレビュー

```bash
npm run preview
```

## テスト

```bash
npm test
```

## 画面構成

- **予約一覧画面 `/`**
  - 現在「予約中」の予約のみを一覧表示します（キャンセル済みは非表示）。
  - 「新規予約」ボタンから予約作成画面へ遷移します。
  - 各行の「キャンセル」ボタンから、その予約をキャンセルできます。
- **新規予約画面 `/new`**
  - 利用者名・リソース名・開始時刻・終了時刻を入力して予約を作成します。
  - 日時入力は `datetime-local` を利用し、送信時に ISO 8601 形式へ変換して API に送ります。

## API 接続設定

- バックエンド API のベース URL は環境変数 `VITE_API_URL` から読み込みます。
- 未設定の場合は `http://localhost:9292` がデフォルトとして利用されます。

例: `.env` ファイルに以下のように記述します。

```bash
VITE_API_URL=http://localhost:9292
```

## 技術スタック

- **React 18**: UI ライブラリ
- **TypeScript**: 型安全性
- **Vite**: 高速なビルドツール
- **React Router**: ルーティング
- **Axios**: HTTP クライアント

## 設計ポイント

- **疎結合な API 呼び出し**
  - `reservationApi` で API 呼び出しを一箇所に集約し、
  - `useReservations` カスタムフックから UI コンポーネントにデータを渡します。
- **UI ロジックの整理**
  - 一覧表示やキャンセル処理は `ReservationList` コンポーネント側ではなく、
    カスタムフックに閉じ込めることでテストや再利用をしやすくしています。
- **TypeScript による型安全性**
  - `Reservation` や `CreateReservationRequest` 型で、
    API レスポンスやリクエストの形を明示しています。


