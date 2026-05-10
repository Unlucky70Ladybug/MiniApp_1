# Mini Book App
学んだ内容をアウトプットするために作成作成した、シンプルな本管理アプリです。
CRUD処理・認証・関連付け・N+1問題など、Rails開発の基礎理解を目的としています。
ユーザー登録やログイン機能に加え、お気に入り登録・気になる本登録・コメント投稿機能を実装しています。

---

## URL

🌐 公開URL
https://miniapp-1-hdbf.onrender.com/

---

## 主な機能

* ユーザー登録
* ログイン / ログアウト
* 本一覧表示
* お気に入り登録
* 気になっている本登録
* コメント投稿

---

## 使用技術

### バックエンド

* Ruby
* Ruby on Rails

### フロントエンド

* Bootstrap

### データベース

* Neon (PostgreSQL)

### インフラ / デプロイ

* Render

### その他

* Git / GitHub

---

## ER図

<img src="app/assets/images/er_diagram.png" width="800">

---

## 工夫した点

* 中間テーブルを用いた「お気に入り」「気になる本」機能の実装
* `counter_cache` を用いたお気に入り数の高速化
* N+1問題を意識した `includes` / `preload` の使用
* Bootstrapを用いたレスポンシブ対応

---

## 今後追加したい機能

* コメントへの返信機能
* 検索機能
* ページネーション
* テストコード追加


