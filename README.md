# 数値解析の理論書用 LaTeX テンプレート（2026年11月25日版）

日本語の理論書を、MacとWindowsで同じソースから組版するためのテンプレートです。
基調色は **RGB(20, 0, 121) / #140079**。本文は黒、見出し・罫線・参照リンクに基調色を使います。
本文は明朝体、章・節・小節の見出しと図・表番号は通常の太さのゴシック体です。
章・節の直後も段落の先頭を字下げします。表紙を0ページとして数え、次のページからアラビア数字を表示します。

見本文・数式・図・表・参考文献は、最初に作成した数値解析の見本に戻しています。
本文は「誤差と安定性の基礎」「反復法と収束の理論」の2章です。
書式は、この版までに調整した設定を共通スタイルに反映しています。

## まず使う

1. ZIPを展開します。
2. 下記のTeX環境を用意します。
3. `bookinfo.tex` の書名・著者・所属などを変更します。
4. テンプレートのフォルダーをターミナル、PowerShell、またはコマンドプロンプトで開き、次を実行します。

```text
latexmk -lualatex -outdir=out main.tex
```

`out/main.pdf` が生成されます。定理の参照や目次、文献を確定するための複数回の処理は、latexmkが自動で行います。
配布物の `sample.pdf` は、編集前の組版見本です。

見本の本文を消す手間を省きたい場合は、`starter.tex` から始めてください。

```text
latexmk -lualatex -outdir=out starter.tex
```

この場合は `out/starter.pdf` が生成されます。`main.tex` と `starter.tex` は独立した入口です。
執筆にはどちらか一方を選びます。

## Mac / Windows の準備

| OS | 推奨するTeX環境 | エンジン |
| --- | --- | --- |
| macOS | [MacTeX（公式）](https://tug.org/mactex/) の標準構成 | LuaLaTeX |
| Windows | [TeX Live（公式）](https://tug.org/texlive/windows.html) のフル構成 | LuaLaTeX |

両OSで、同じ年度のTeX Liveと、できるだけ同じパッケージの版を使うと改ページの違いを抑えられます。
ソースファイルはすべて **UTF-8** で保存してください。日本語書籍用の `ltjsbook` クラスと
原ノ味フォントを使います。ヒラギノ、游明朝などのOS固有フォントを別途指定する必要はありません。

インストール後、エディターやターミナルを開き直し、`lualatex --version` と `latexmk -v` が動くことを確認します。
Windowsでは、例えば `C:\texwork\numerical-analysis-template` のように、半角英数字で短い作業パスを選ぶと扱いやすくなります。
TeX Live自体のインストール先については、公式のWindows向け手順に従ってください。

BasicTeXなどの最小構成には、以下のパッケージが含まれない場合があります。
管理にはTeX Live Utility（Mac）またはTeX Live Managerを使用できます。
このテンプレートを使うだけなら、フル構成が簡単です。

主な依存パッケージ：
`luatexja`, `haranoaji`, `lm`, `amsmath`, `amsfonts`, `mathtools`, `amscls`, `bm`,
`geometry`, `xcolor`, `titlesec`, `fancyhdr`, `caption`, `booktabs`,
`tools`, `enumitem`, `siunitx`, `listings`, `algorithms`, `algorithmicx`,
`aliascnt`, `tcolorbox`, `needspace`, `etoolbox`, `pgf`, `pgfplots`, `natbib`, `hyperref`, `bookmark`, `cleveref`, `latexmk`。文献処理には `bibtex` を使用します。
これらに必要な依存パッケージもTeXのパッケージ管理で導入します。

初回のLuaLaTeX処理はフォント情報の作成に時間がかかることがあります。
Python、外部の構文色付けプログラム、shell-escape設定は不要です。

## ファイルの役割

```text
numerical-analysis-template-2026-11-25/
  main.tex                       見本全体の入口
  starter.tex                    執筆開始用の短いひな形
  bookinfo.tex                   書名・著者・所属・版・日付
  numericalbook.sty              書式全般・図表番号・本文の引用形式・数式コマンド
  references.bib                 参考文献データ
  jnumtheory-sorted.bst           全角区切り・欧文から和文の順に整列する文献スタイル
  latexmkrc                      Mac / Windows 共通のビルド設定
  sample.pdf                     組版見本（編集前の状態）
  frontmatter/
    preface.tex                  はじめに
    notation.tex                 記号一覧
  chapters/
    01-foundations.tex            ノルム・条件数・摂動評価の見本
    02-iterations.tex             不動点反復・Newton法の見本
  figures/
    convergence.tex               PGFPlotsの収束図
  appendices/
    writing-guide.tex             執筆・組版の手引き
  .vscode/settings.json           LaTeX Workshop用の任意設定
```

## 理論書向けの機能

- 表紙、はじめに、目次、記号一覧、本文、付録、参考文献。
- ページ番号はアラビア数字の通し番号。表紙は0ページとして数え、番号は非表示。次のページを1とし、本文でもリセットしません。
- 章単位の数式・図・表・アルゴリズムの番号。
- `definition`, `theorem`, `lemma`, `proposition`, `corollary`, `example`, `remark` が章内で番号を共有。
- `proof`（証明）、`exercise`（演習）、`solution`（解答例）。演習は独立した番号。
- 定義・定理・補題・命題・系の枠はページをまたげる構成。
- `\cref{...}` による日本語の相互参照とPDF内リンク。
- `algorithm` + `algpseudocode` による擬似コード。
- `booktabs` と `siunitx` による表・小数点位置の揃った数値。
- PGFPlotsによる収束図、`listings` によるソースコード表示。
- BibTeX + natbibによる著者名・年度の引用と、番号付きの文献一覧。欧文の著者名順、続いて日本語の読み順に整列します。著者名の後を全角コロン、項目間を全角カンマで区切ります。

本文の見本はテンプレートの使い方を示すための内容です。書籍本文は差し替えてください。

## 定理と参照の書き方

```latex
\begin{theorem}[収束定理]\label{thm:convergence}
  仮定と結論を記す。
\end{theorem}
\begin{proof}
  証明を記す。
\end{proof}

\cref{thm:convergence}より、結論を得る。
```

`\cref` が「定理」などの種別と番号を補います。数式は `\cref{eq:...}` または `\eqref{eq:...}`、
章・節を自然な日本語で参照したいときは `第\ref{chap:...}章`、`第\ref{sec:...}節` も使えます。
このスタイルでは文中の自動参照を `\cref` に統一してください。

```latex
\begin{equation}\label{eq:system}
  A\vect{x}=\vect{b},\qquad
  \norm{A\vect{x}}_2\le\norm{A}_2\norm{\vect{x}}_2
\end{equation}
```

主な数式コマンド：

| 入力 | 意味 |
| --- | --- |
| `\R`, `\C`, `\N`, `\Z` | 数の集合 |
| `\vect{x}` | 太字のベクトル |
| `\norm{x}`, `\norm*{...}` | ノルム、括弧の自動サイズ調整 |
| `\abs{x}`, `\abs*{...}` | 絶対値 |
| `\inner{x,y}` | 内積 |
| `A^{\trans}` | 転置 |
| `\cond(A)` | 条件数 |
| `\diag`, `\rank`, `\tr`, `\spec` | 行列の演算子・スペクトル |
| `\epsmach` | 機械イプシロン |
| `\bigO(h^p)` | オーダー記号 |
| `\dd x` | 立体の微分記号 |

`\epsmach` が表す量は本文で定義してください。見本では「1の次に大きい浮動小数点数と1との差」としています。

## 章を追加する

`chapters/03-interpolation.tex` などを作成します。

```latex
% !TeX root = ../main.tex
\chapter{補間と近似}
\label{chap:interpolation}
\chapterabstract{この章で学ぶ内容を記す。}
\section{多項式補間}
本文を記す。
```

`main.tex` の `\mainmatter` と `\appendix` の間に追加します。

```latex
\include{chapters/03-interpolation}
```

執筆中の章だけを処理する場合は、プリアンブルに
`\includeonly{chapters/03-interpolation}` と記載できます。
全体の目次・相互参照を確かめる際は、これを外して全章を処理してください。

## 色・用紙・ページの調整

基調色は `numericalbook.sty` 冒頭の1か所で変更できます。

```latex
\definecolor{BookPrimary}{RGB}{20,0,121}
```

標準は **JIS B5（182 × 257 mm）**、本文11pt指定、内側25mm・外側20mmの余白です。
日本語文字サイズは `ltjsbook` の和欧文の比率に従います。
章は空白ページを増やさずに開始します。用途に応じ、次のように変えられます。

| 変更 | 設定 |
| --- | --- |
| A4にする | 入口ファイルのクラスオプションを `a4paper` に変え、`\usepackage{numericalbook}` の直後に `\BookLayoutAfour` を追加 |
| 章を右ページから始める | クラスオプションを `openany` から `openright` に変更 |
| 文字サイズを変える | クラスオプションの `11pt` を `10pt` または `12pt` に変更 |
| 余白を変える | スタイル内の `\BookLayoutBfive` または `\BookLayoutAfour` の数値を変更 |

印刷会社から判型・綴じ代・塗り足し・カラープロファイルの指定がある場合は、入稿仕様に合わせて調整してください。
付属PDFはRGB指定の執筆・閲覧用です。

## 文献とコード

`references.bib` に文献を追加し、`\citep{higham2002}` または `\citet{higham2002}` で引用します。
引用された文献だけが文献一覧に出ます。

| 入力 | 本文の表示例 |
| --- | --- |
| `\citep{higham2002}` | (Higham，2002) |
| `\citet{higham2002}` | Higham (2002) |
| `\citep{burden2016}` | (Burden et al.，2016) |
| `\citep*{burden2016}` | 全著者名を含む引用 |

著者2名までは両方、3名以上は筆頭著者と et al. を本文に表示します。
参考文献一覧では全著者を表示します。

付属の `jnumtheory-sorted.bst` を `main.tex` と同じフォルダーへ置き、
入口ファイルの末尾で次のように指定します。`\bibliographystyle` は1回だけ記述します。

```latex
\bibliographystyle{jnumtheory-sorted}
\bibliography{references}
```

一覧の表示順は、英語などの欧文文献を著者の姓のA-Z順、その後に日本語文献を読みの50音順です。
同じ著者は出版年の古い順、年不明は後に配置します。
文献番号は全体で [1]、[2]…と続き、本文の引用は著者名・年度の形式です。
本文の引用順や `.bib` 内の記載順に左右されません。

基本の出力は `著者名：タイトル，文献名，ページ，出版年` です。
書籍は文献名に相当する位置に出版社、WebサイトはURLを出力します。
巻号・版・DOI・URL・`note` がある場合は出版年の前に出力します。
欠けている任意項目は省略します。タイトルの大文字・小文字は登録どおりに保持します。

欧文文献には言語や読みの追加は不要です。日本語文献は次のように登録します。
この例は入力方法を示す架空の文献で、見本の参考文献一覧には含めていません。

```bibtex
@book{sample_japanese,
  author    = {{山田太郎} and {鈴木花子}},
  language  = {japanese},
  yomi      = {やまだたろう},
  title     = {書籍のタイトル},
  publisher = {出版社名},
  year      = {2026}
}
```

`yomi` は並べ替え専用で、印刷されません。
筆頭著者の氏名、著者がない編集書籍では編集者、団体著者では団体名の読みを指定します。
「（編）」は読みには含めません。入力は全角ひらがなに統一すると扱いやすくなります。
全角カタカナ、小書き、濁音・半濁音、長音「ー」にも対応しています。
基本の仮名で読み全体を比較し、同じなら清音・濁音・半濁音、通常の仮名・小書きの順で比較します。
長音は直前の仮名の母音に置き換えて比較します。
漢字・ローマ字・半角カナ・繰り返し記号は読みには使わず、全角ひらがなに書き下してください。
日本語指定で読みを忘れると警告が出て、日本語グループの最後に置かれます。
このスタイルでは `yomi` がある文献も日本語グループに入ります。

欧文著者名は `author = {John Smith and Alice Jones}` のように `and` で区切ります。
日本語の著者名は上の例のように一人ずつ囲みます。
編者は `editor = {{編集団体名}}` と登録すると、一覧に「（編）」が付きます。
ページは `pages = {101--115}`、版は `edition = {2}` のように登録します。
ページのデータに `pp.` は含めず、DOIは `doi = {10.xxxx/xxxxx}` のように識別子を登録します。
Webサイトは `@misc` とし、`url` にURL、`note` に参照日を入れます。
出版年が不明な場合は `year = {n.d.}` を指定すると、本文の引用と一覧の両方に反映されます。
`.bib` の項目を区切るカンマは半角のままにします。

本文でまだ引用していない文献を載せるには、`\bibliography` の前へ
`\nocite{文献キー}` を追加します。登録したすべての文献を載せる場合は `\nocite{*}` とします。

このスタイルは、現在の設定どおり通常の BibTeX で処理します。
専用の文献スタイルは `unsrtnat.bst` の改変版です。
元のファイルとLPPLのライセンス文書は `licenses` フォルダーに同梱しています。

`listings` の見本は英数字のコードを想定しています。日本語のコメントを含むコードの禁則・折り返しは
この設定では保証していません。説明はコード外の本文に書く方法が簡単です。

収束図には `pgfplots` を使います。使わない場合は、`main.tex` の
`\usepackage{pgfplots}` と `\pgfplotsset{compat=1.18}`、および図の挿入箇所を削除できます。
`starter.tex` は最初からPGFPlotsを読み込みません。

## エディター

- VS Code + LaTeX Workshopを使う場合は、同梱の `.vscode/settings.json` がLuaLaTeXの処理手順を指定します。`.tex` の保存時にビルドし、PDFと補助ファイルを `out` フォルダーへ出力します。
- TeXShop等を使う場合は、エンジンにLuaLaTeXを選んでください。目次や文献も含む一括処理には上記のlatexmkコマンドが確実です。
- `starter.tex` を別の名前に変えた場合は、その名前をコマンドに指定してください。

latexmkを使わずに組版する場合は、先に `out` フォルダーを作成し、次の順に処理します。

```text
lualatex -output-directory=out main.tex
bibtex out/main
lualatex -output-directory=out main.tex
lualatex -output-directory=out main.tex
```

## よくある問題

| 症状 | 対処 |
| --- | --- |
| `lualatex` / `latexmk` が見つからない | TeXのインストール完了後にターミナルとエディターを再起動し、実行ファイルの検索パスを確認 |
| `ltjsbook.cls` や `.sty` がない | TeXのパッケージ管理で不足分を導入。フル構成での利用を推奨 |
| 原ノ味フォントが見つからない | `haranoaji` パッケージを確認 |
| フォントの初回処理が長い | フォント情報の作成が終わるまで待って再実行 |
| 参照が `??` になる | ラベルの綴りを確認し、latexmkで再処理 |
| PDFを更新できない（Windows） | PDFビューアーでファイルを閉じて再処理 |
| 長い数式が余白から出る | `align` / `split` / `multline` で適切に分割 |

補助ファイルだけを消すには、対象を指定して `latexmk -outdir=out -c main.tex` を実行します。
`latexmk -outdir=out -C main.tex` は生成PDFも消すため、使い分けてください。

## 確認範囲

macOS / TeX Live 2026 / LuaHBTeX 1.24.0 / latexmk 4.88 で、見本と執筆開始用ファイルを検証しています。
専用の文献スタイルは、日本語・英語の論文、書籍、Webサイト、編集書籍、会議録で確認しています。
欧文から和文へのグループ順、読み順、濁音・半濁音・小書き・長音、同一著者の年度順、同一年度の a/b も確認しています。
フォントのスケール通知や `caption` のクラス判定に関する既知の警告が出ることがあります。
Windows実機での動作確認は行っていません。フォント、相対パス、ビルド設定には両OSで共通のものを使用しています。
古いTeX環境ではパッケージの更新が必要になる場合があります。

## 公式資料

- [LuaTeX-ja](https://ctan.org/pkg/luatexja)：日本語組版とクラス。
- [原ノ味フォント](https://ctan.org/pkg/haranoaji)：TeX配布の日本語フォント。
- [latexmk](https://ctan.org/pkg/latexmk)：目次・参照・文献を含む自動処理。
- [MacTeX](https://tug.org/mactex/) / [TeX Live on Windows](https://tug.org/texlive/windows.html)：OSごとの導入手順。
- [Higham, Accuracy and Stability of Numerical Algorithms](https://epubs.siam.org/doi/book/10.1137/1.9780898718027)：見本の参考文献。
- [Burden / Faires / Burden, Numerical Analysis](https://www.cengage.ca/c/etextbook-numerical-analysis-10e-burden-faires-burden/9780357705315/?filterBy=Higher-Education)：見本の参考文献。

テンプレート本体と見本文は、自由に改変し、ご自身の原稿に利用できます。
TeXの各パッケージ・フォントには、それぞれの配布ライセンスが適用されます。
