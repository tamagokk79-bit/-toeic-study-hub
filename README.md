# TOEIC Study Hub

誰でもTOEIC Listening / Writingの問題を投稿・閲覧できる静的Webアプリです。Supabaseをバックエンドとして使用します。

## 1. Supabaseを準備
1. https://supabase.com でアカウントを作成し、新しいProjectを作成。
2. Dashboard > SQL Editorで `schema.sql` の内容を実行。
3. Project Settings > APIからProject URLと anon / publishable keyをコピー。
4. `app.js` 冒頭の `SUPABASE_URL` と `SUPABASE_ANON_KEY` を置き換える。秘密鍵(service_role key)は絶対にブラウザへ置かない。

## 2. ローカルで確認
このフォルダで簡易HTTPサーバーを起動:
`python -m http.server 8000`
ブラウザで `http://localhost:8000` を開く。

Supabase設定前はサンプル問題のみ表示されます。設定後は投稿がデータベースに保存され、他の訪問者にも表示されます。

## 3. インターネットに公開
1. このフォルダをGitHubの新しいrepositoryへアップロード。
2. https://app.netlify.com/ または https://vercel.com/ にログインしてrepositoryをImport。
3. Framework presetはNone、Build commandは空欄、Publish directoryは `.` に設定してDeploy。
4. 発行されたURLを共有すれば誰でもアクセスできます。

## 機能
- Listening / Writing分類、Part絞り込み、キーワード検索
- 問題・選択肢・正解・解説の投稿
- 音声ファイルアップロードと再生
- Supabaseで全利用者に共有

## 公開前の重要事項
このサンプルは匿名投稿を許可するため、スパム・不適切投稿・ストレージ乱用の対策が必要です。公開前にCAPTCHA、投稿頻度制限、通報・管理者削除機能、ファイルサイズ/形式制限、利用規約とプライバシーポリシーを追加してください。匿名ユーザーが投稿できる設計なので、投稿者の本人確認は行いません。問題文や音声の著作権を確認し、許諾のないTOEIC公式問題・音声は転載しないでください。
