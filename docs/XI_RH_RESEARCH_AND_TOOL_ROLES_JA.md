# Ξ-RH 研究分担表・無料利用境界（日本語）

**正本:** GitHub の K リポジトリ。全ての発見・計算・形式化結果は、出典と証拠ラベルを付けて K に集約する。  
**調査日:** 2026-12-07  
**注意:** Star 済み公開リポジトリ一覧は、親 Ω-RH ブランチ内に保存された取得スナップショット（取得元の cache acquisition timestamp: 2026-11-09、文書上の再確認日: 2026-12-02）を継承する。2026-11-09 以降の Star 変更、非公開 Star は反映されない可能性があり、最新の完全一覧であるとは主張しない。

## 1. 分担の基本ルール

1. 各ツールは専門性に従って独立した検算・検索を行う。外部ツール出力は証明ではない。
2. Lean / Rocq 等の信頼カーネルが受理した証明項、査読済み文献の定理、有限計算、プレプリントの主張を区別する。
3. GitHub K を唯一の正本とする。同一文書を複数 SaaS に二重管理しない。
4. 外部リポジトリへ issue や commit を投稿しない。Star 済みリポジトリには「研究上の役割」を与えるだけで、外部メンテナに作業を割り当てたという意味ではない。
5. 無料枠・個別 quota が確認できないサービスでは実行しない。検索/Fetch と有料 Research、GitLab Orbit credits、Deepnote の計算枠を混同しない。

## 2. Star 済みリポジトリの役割

### A. 形式証明・論理・定理探索

| リポジトリ | Ξ-RH の担当 | 境界 |
|---|---|---|
| [leanprover-community/mathlib4](https://github.com/leanprover-community/mathlib4) | **主形式化基盤。** 複素解析、解析的消滅次数、有限群、表現論、線形独立、確率測度、弱収束の抽象層を形式化する。 | 全 Langlands 理論や全 L 関数の完成済みライブラリがあるとは仮定しない。既存 API を検索してから実装する。 |
| [lean-dojo/LeanDojo-v2](https://github.com/lean-dojo/LeanDojo-v2) | Mathlib の補題検索、証明候補・tactic 候補生成、証明探索の再現性評価。 | 候補の正当性は Lean カーネルが決める。生成モデルの説明を PROVED としない。 |
| [VladimirReshetnikov/ProveIt](https://github.com/VladimirReshetnikov/ProveIt) | 自然言語の補題・証明スケッチを機械検証可能な形式へ移す候補。 | 高度な保型理論の未解決補題を自動証明したとみなさない。 |
| [graph-theory-AI/graph-theory-rocq](https://github.com/graph-theory-AI/graph-theory-rocq) | Rocq による有限グラフ・組合せ構造の独立検証。有限 toy model の補題を Lean と比較する。 | 零点解析・保型性の証明とは分離。 |
| [rocq-community/fourcolor](https://github.com/rocq-community/fourcolor) | 大規模形式証明の分割・CI・検証可能な証明証明書の運用を参照する。 | 四色定理は Ξ-RH の数学的根拠ではない。 |
| [math-comp/math-comp](https://github.com/math-comp/math-comp) | Rocq 側の有限群・表現・代数構造の形式化。GAP による有限例と仕様を照合する。 | Lean 側の定理と同じ命題・仮定を確認して初めてクロスチェックと呼ぶ。 |
| [rocq-community/graph-theory](https://github.com/rocq-community/graph-theory) | 有限グラフ・組合せ補題、S2/S3 の離散化した toy model の検査。 | 解析的極限の代用ではない。 |
| [MizarSystem/MML](https://github.com/MizarSystem/MML) | 既存の数学定義・定理の独立表現を検索し、用語・仮定の漏れを探す。 | 未収録の保型理論があるとは仮定しない。 |
| [rocq-archive/zfc](https://github.com/rocq-archive/zfc) | 集合論的基礎・メタ理論の比較。 | Ξ-RH の公理を増やすためには使わない。 |
| [metamath/metamath-exe](https://github.com/metamath/metamath-exe) | 小さな論理・代数補題の独立証明チェッカー。 | 解析的 L 関数の理論全体を形式化済みとはみなさない。 |
| [metamath/set.mm](https://github.com/metamath/set.mm) | 集合論・初等代数の第二形式化先として定義の齟齬を探す。 | Mathlib の保型理論を置き換えない。 |
| [isabelle-prover/mirror-isabelle](https://github.com/isabelle-prover/mirror-isabelle) | 実解析・複素解析・測度論の補題を Isabelle/HOL で独立再構成する候補。 | 異なる型・仮定での同名定理を同値と扱わない。 |
| [isabelle-prover/mirror-afp-devel](https://github.com/isabelle-prover/mirror-afp-devel) | Archive of Formal Proofs から既知定理を探し、仮定と版を照合する。 | 文献定理の対象と形式化対象が一致するか監査する。 |
| [google-deepmind/cryptids](https://github.com/google-deepmind/cryptids) | Lean / AI theorem proving の証明例・探索フローの参考。 | 暗号の内容を Ξ-RH の証拠としない。 |

### B. 数論・代数・有限群・数値統計

| リポジトリ | Ξ-RH の担当 | 境界 |
|---|---|---|
| [flintlib/flint](https://github.com/flintlib/flint) | 多倍長整数・多項式・数論の高速計算。局所多項式、Euler 因子、係数計算、数値零点実験の基盤候補。 | 有限精度の値から解析的等式・零点位置を証明しない。 |
| [sympy/sympy](https://github.com/sympy/sympy) | D2 の twist sign、Gamma 因子、有限 Euler 因子、漸近展開の記号検算。 | 記号簡約は解析接続や一様誤差評価の証明ではない。 |
| [sagemath/sage](https://github.com/sagemath/sage) | GAP / FLINT 等を束ね、保型形式・有限群・Artin 因子・数値 L 関数・零点統計の再現 notebook を作る。 | 実験条件・精度・入力を保存し、COMPUTED と記録する。 |
| [gap-system/gap](https://github.com/gap-system/gap) | 有限群、共役類、既約指標、置換表現、有限像 Artin 表現を計算し、Q1 の有限例と ST 結合群の候補を検査する。 | 有限群の例は強 Artin や全 Sato–Tate の一般証明ではない。 |
| [Macaulay2/M2](https://github.com/Macaulay2/M2) | 可換環論・代数幾何・加群・表現環の有限計算。モチーフ側で現れる有限代数的関係式やイデアルを調べる。 | Galois 表現の automorphy や純性を自動判定しない。 |
| [Singular/Singular](https://github.com/Singular/Singular) | Gröbner 基底・消去計算。有限代数関係、表現の不変式、局所モデルの検算。 | 超越数の代数的独立性を有限計算だけで証明しない。 |
| [cvc5/cvc5](https://github.com/cvc5/cvc5) | 有限代数・整数・有理数制約の充足可能性、有限モデル・反例候補探索。定義の整合性チェックに使う。 | RH、Sato–Tate、漸近分布、Schanuel を SMT で証明したとしない。 |
| [graphillion/graphillion](https://github.com/graphillion/graphillion) | 有限グラフ族を効率よく列挙し、有限 toy model の入力を作る。 | 主たる解析・数論証明には直接使わない。 |
| [emil79/flagmatic](https://github.com/emil79/flagmatic) | flag algebra / SDP による有限組合せ不等式の探索。 | Ω-RH で棄却した素朴な Weil-Gram 行列案の正当化には使わない。 |

### C. 数学文書・証拠台帳・限定的参照

| リポジトリ | Ξ-RH の担当 | 境界 |
|---|---|---|
| [graph-theory-AI/graph-conjectures](https://github.com/graph-theory-AI/graph-conjectures) | 未解決予想の定義・反例・証拠状態を管理する台帳設計の参考。 | グラフ理論の証拠を L 関数の根拠へ転用しない。 |
| [naproche/naproche](https://github.com/naproche/naproche) | 定義・初等補題・条件付き推論を自然言語に近い形で形式化する。 | 保型性・Schanuel・零点の代数的独立性が自動的に証明されるとは考えない。 |
| [bbchallenge/bbchallenge-proofs](https://github.com/bbchallenge/bbchallenge-proofs) | 計算証明の証明書・独立検証器・再現可能性の運用を参照する。 | Busy Beaver の数学的内容は Ξ-RH と無関係。 |
| [jeff87654/busy-beaver](https://github.com/jeff87654/busy-beaver) | 大規模計算証明の監査・再現可能な成果物の参考。 | 研究命題の証拠として引用しない。 |
| [MeniRosenfeld/TransfiniteOrdinalCalculator](https://github.com/MeniRosenfeld/TransfiniteOrdinalCalculator) | 原則対象外。必要になった場合のみ、順序数演算の仕様比較に限定。 | 保型 L 関数・解析的整数論とは混同しない。 |
| [koteitan/basmat-2.x](https://github.com/koteitan/basmat-2.x) | 原則対象外。巨大数実装・記法の仕様比較に限定。 | 超越数論的主張の証拠にしない。 |
| [hypcos/incremental-googology](https://github.com/hypcos/incremental-googology) | 原則対象外。巨大数・未解決問題の管理方法の参考に留める。 | 解析的整数論の数学的根拠ではない。 |

## 3. 利用可能なプラグイン／コネクタ分担

ここで「利用可能」はこの会話環境のツール一覧に存在したという意味であり、全サービスの個別無料 quota を確認済みという意味ではない。実際に使用したもの、読み取りのみのもの、今回は使わないものを区別する。

| Plugin / connector | Ξ-RH 担当 | 今回の使用境界 |
|---|---|---|
| GitHub | K の唯一の正本。定義・参考文献・役割表・Lean 形式化・PR・CI の管理。 | **実使用。** Ω-RH を読み、Ξ-RH 専用ブランチに文書を追加する。main へ直接統合しない。 |
| Sider Scholar | OpenAlex 等で論文・書誌・PDF を発見し、文献台帳候補を集める。 | **実使用。** Sato–Tate、moments、zero independence の検索。OpenAlex 検索結果は全件査読済みという意味ではない。 |
| Parallel Search / Fetch | 一次資料・最近の研究・定義の正確な条件を検索・抽出する。 | **Search を使用。** Search/Fetch は無料利用可能の説明に従う。ログインを要する Research は呼ばず、クレジット消費を避ける。 |
| Wolfram | 記号計算、Euler 因子、Barnes G、数値零点、漸近式の検算。 | **実使用。** Wolfram Context と限定的な式検算。計算出力を証明と扱わない。 |
| Context7 | Lean 4 / Mathlib / Sage 等の現行 API とバージョン仕様を確認する。 | **実使用。** Lean / Mathlib の文書を照会。API 名を推測で記述しない。 |
| GitLab (Beta) | 将来の読み取り専用ミラー・別 CI・差分レビュー候補。 | **読み取り確認のみ。** 接続ユーザーに対応する K ミラー・Star 済みプロジェクトは見つからなかった。Orbit は credits 消費のため使用しない。 |
| Deepnote | Sage / Python の再現可能 notebook、零点間隔・混合相関・族平均の可視化。 | 個別無料枠を確認できる場合のみ。今回実行していない。 |
| Notion | 既存研究ノート・文献台帳の検索。 | K を正本にするため、今回書き込み・二重保存しない。 |
| Linear | 研究 Issue・依存タスク・milestone。 | GitHub Issues / Projects と重複するため今回は未使用。 |
| Asana | 大きな研究タスクの担当・進捗。 | GitHub と Linear に重複するため今回は未使用。 |
| Atlassian Rovo | Jira / Confluence 内に既存研究資料がある場合の検索。 | 今回は対象 workspace の研究資料を確認していない。 |
| Slack | 共同研究者との議論・レビュー通知。 | 明示的な投稿依頼がないため投稿しない。 |
| Automations | 新論文・改訂・CI 変化の定期監視。 | 今回 monitor / reminder は作成しない。 |
| Tavily | Parallel が取得できない公開ページの検索バックアップ。 | 今回は重複検索を避けて未使用。 |
| Adobe | 論文図版・発表用図の仕上げ。 | 数学的検証には使わない。 |
| Canva | 研究発表スライド・概要図。 | 発表物が必要な段階まで未使用。 |
| Figma | 定義依存・研究ワークフローの図式設計。 | 図表制作が必要な段階まで未使用。 |
| Amplitude | 研究 Web アプリの利用イベント分析。 | L 関数の数学的検証には不要。 |
| PostHog | 研究 Web アプリのイベント・性能計測。 | L 関数の数学的検証には不要。 |
| Malwarebytes | 外部実行ファイル・配布物 URL の評判確認。 | 証明の正しさを判定しない。 |
| Convex | 研究用 Web アプリのバックエンド。 | 現時点でアプリを作らないため未使用。 |
| Floot | フルスタック研究ツールの構築・公開。 | 現時点で対象外。 |
| Neon | PostgreSQL。実験メタデータの保管。 | Git 上の Markdown / CSV で足りるため未使用。 |
| Supabase | DB / Auth / Storage。 | バックエンドが必要になるまで未使用。 |
| Vercel | 研究仕様・ダッシュボードの公開。 | GitHub Markdown を正本とするため未使用。 |
| files | 会話添付・Library 内の研究資料検索と引用。 | 今回の依頼に資料添付がないため未使用。 |
| Plugin Management | 接続状態・利用可能機能・権限の把握。 | 課金を生む接続・操作を避ける。 |

## 4. Ξ-RH の作業フローと担当責任

1. **文献の発見・主張分類 — Sider Scholar / Parallel:** 研究分野ごとに一次論文・査読版・プレプリントを分ける。文献ごとに「その論文が証明した命題」「追加仮定」「本仕様への未充足部分」を書く。
2. **定義・反例監査 — Wolfram / SymPy / Sage:** Euler 因子、Frobenius 規約、Gamma 因子、twist sign、モーメント定数、有限例を独立に検算する。出力は COMPUTED。
3. **有限群・Sato–Tate 候補 — GAP / Sage / Mathlib / MathComp:** 有限像・指標・結合群候補を計算し、有限例で反例または関係式を探す。有限例を一般予想の証明としない。
4. **幾何・代数計算 — Macaulay2 / Singular / FLINT:** 有限代数多様体・イデアル・表現環・局所多項式を計算する。超越数の代数的独立性は有限代数計算から断定しない。
5. **形式証明 — Mathlib を主系、Rocq/MathComp・Isabelle・Metamath を比較系:** 定義・抽象補題・既知定理の条件付き帰結を kernel-check する。LeanDojo / ProveIt は候補生成だけにする。
6. **統計実験 — Sage / FLINT / Deepnote:** 有限高さの零点間隔、同時相関、局所因子の分布、モーメントを再現可能に計算する。実験は S1–S3 / V / B の証明ではない。
7. **自然言語形式化 — Naproche:** 初等補題・仮定の記述・仕様の曖昧さを洗い出す。高度な Langlands・Schanuel の解決器として扱わない。
8. **SMT 反例探索 — cvc5:** 有限モデル・算術制約・型や論理量化の誤りを探す。連続解析や無限極限の証明に用いない。
9. **統合・監査 — GitHub:** すべての結果を K に集め、CI、sorry/admit 検査、axiom audit、参考文献監査を実施する。

## 5. 無料利用の記録と制約

**この作業で実際に呼び出した機能:** GitHub の読み取りとブランチ作成、Sider Scholar の OpenAlex 検索、Parallel Search、Wolfram Context / 限定的な記号計算、Context7 の Lean 文書検索、GitLab の読み取り確認。Parallel のログイン必須 Research、GitLab Orbit credits、Deepnote の notebook、外部の有料 API は使用しない。

**不明な点:** 接続アカウントごとの残 quota、無料枠の残量、外部サービスの個別契約状況はこの会話から完全には判定できない。したがって「全てのサービスが無制限に無料」とは主張しない。無料であることを確認できない実行は行わず、必要になればユーザーが利用可能範囲を確認してから実行する。

## 6. 証拠の昇格条件

- PREPRINT → PROVED: 査読状況だけでなく、正確な theorem・hypothesis・訂正履歴を独立に確認する。
- COMPUTED → PROVED: 有限計算を解析的・代数的な一般証明へ置き換え、信頼カーネルまたは査読証明で確認する。
- FORMALIZED_ASSUMPTION → PROVED: 仮定そのものを既存の公理・定理から導出する。仮定を別名で再宣言しても昇格しない。
- HEURISTIC → CONJECTURE / PROVED: 予測は定義を固定してから予想として採用し、証明は独立して行う。

**最終原則:** 各ツールの役割は「その道具が実際に検証できる対象」に限定する。AI・CAS・SMT・検索エンジンの一致は数学的証明ではない。正本に残すのは、入力・版・仮定・出力・検証方法を再現できる結果のみ。
