# 単語帳アプリ セットアップ手順

パソコン(Windows)とスマホ(iPhone)で使える、自分専用の単語帳アプリです。
ネット上に置いて(GitHub Pages)、記録の同期に Supabase を使います。どちらも無料プランで足ります。

所要時間はだいたい 20〜30 分です。

---

## 1. Supabase(記録の保存先)を用意する

1. https://supabase.com を開き、「Start your project」からアカウントを作る(GitHub アカウントでログインすると早い)。
2. 「New project」を押す。
   - Name:`tango`(何でもよい)
   - Database Password:自分で決める(あとで使わないが、控えておく)
   - Region:`Northeast Asia (Tokyo)`
3. プロジェクトができたら、左メニューの **SQL Editor** を開く。
   - このフォルダの `schema.sql` の中身を全部貼り付けて **Run** を押す。「Success」と出れば OK。
4. 左メニューの **Authentication → Sign In / Providers → Email** を開き、**Confirm email をオフ** にして保存する。
   (オンのままでもよいが、その場合は新規登録のあとに届く確認メールのリンクを開く必要がある)
5. 左メニュー下の **Project Settings → API Keys** を開き、次の 2 つをコピーしておく(画面上部の **Connect** ボタンからも見られる)。
   - **Project URL**(`https://xxxx.supabase.co` の形)
   - **Publishable key**(`sb_publishable_...` で始まる文字列)。古い画面の場合は **anon public** キー(`eyJ...`)でも可。
   - ※ この鍵はアプリに書き込んで公開して大丈夫な鍵です。**Secret key / service_role は絶対に使わないこと。**

---

## 2. GitHub Pages(アプリの置き場所)に公開する

1. https://github.com でアカウントを作る。
2. 右上の「+」→ **New repository**。
   - Repository name:`tango`
   - **Public** を選ぶ(無料プランの Pages は Public のみ)
   - 「Create repository」
3. 「uploading an existing file」のリンクを押し、zip を解凍した中身(`index.html`、`config.js`、`sw.js`、`manifest.webmanifest`、`schema.sql`、`SETUP.md`、`data` フォルダ、`icons` フォルダ)を **全部まとめてドラッグ** して、「Commit changes」。
4. リポジトリの一覧で `config.js` を開き、右上の鉛筆マークで編集する。1-5 でコピーした 2 つを `""` の中に貼り付けて「Commit changes」。
   ```js
   window.TANGO_CONFIG = {
     supabaseUrl: "https://xxxx.supabase.co",
     supabaseAnonKey: "eyJ..."
   };
   ```
5. リポジトリの **Settings → Pages** を開き、Source を **Deploy from a branch**、Branch を **main / (root)** にして Save。
6. 1〜2 分待つと、同じ画面に URL(`https://ユーザー名.github.io/tango/`)が出る。これがアプリの住所。

---

## 3. 各端末にインストールする

### Windows(Edge または Chrome)
1. 上の URL を開く。
2. Edge:右上「…」→「アプリ」→ **このサイトをアプリとしてインストール**
   Chrome:右上「⋮」→「キャスト、保存、共有」→ **ページをアプリとしてインストール**
3. スタートメニューに「単語帳」が入る。タスクバーにピン留めしておくと便利。

### iPhone(Safari)
1. Safari で上の URL を開く(Chrome アプリではなく Safari で)。
2. 下の共有ボタン → **ホーム画面に追加** → 追加。
3. ホーム画面の「単語帳」アイコンから、アプリとして開ける。

---

## 4. ログインして同期する

1. 最初の 1 台で、アプリ上部の **ログインして同期** → メールアドレスとパスワードを入れて **新規登録**。
2. 残りの端末では、同じメールアドレスとパスワードで **ログイン**。
3. 上部に「同期しています(最終同期 ◯:◯◯)」と出れば完了。

全部の端末でログインできたら、Supabase の **Authentication → Sign In / Providers** で
**Allow new users to sign up をオフ** にしておくと、ほかの人がアカウントを作れなくなります。

---

## メモ

- ネットにつながっていなくても開けます。その間の記録は端末に保存され、つながったときに送られます。
- 単語を増やす(英語など)ときは、新しいデータファイルを GitHub にアップロードし直すだけです。
- Supabase の無料プランは、**1 週間まったく使わないとプロジェクトが一時停止** します。止まった場合は Supabase のダッシュボードで「Restore」を押せば戻ります(その間もアプリ自体は使えます)。
- アプリを新しい版に差し替えたあと、古い画面が出るときは、アプリを一度閉じて開き直してください。
