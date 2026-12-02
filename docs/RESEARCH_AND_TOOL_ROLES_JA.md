# Ω-RH 研究分担表（日本語）

**原則:** K を唯一の正本とする。以下は各ツール／リポジトリに与える担当であり、外部リポジトリを変更した、外部チームに仕事を割り当てた、あるいは未接続のサービスを起動したという意味ではない。

## 1. Star 済み公開リポジトリ

2026-12-02 に取得できた GitHub 公開 Star API の一覧は30件で、page 2 は空だった。取得元の cache acquisition timestamp は 2026-11-09。2026-11-09 以降の Star 更新、非公開 Star はこの一覧に含まれない可能性がある。

### 形式証明・論理

| リポジトリ | 担当 |
|---|---|
| [leanprover-community/mathlib4](https://github.com/leanprover-community/mathlib4) | 主形式化基盤。複素解析、Gamma、Dirichlet L、測度論、点測度、確率測度の定義・証明。 |
| [lean-dojo/LeanDojo-v2](https://github.com/lean-dojo/LeanDojo-v2) | 定理検索、補題/tactic 候補、Lean proof workflow の評価。生成結果は Lean kernel で必ず検証。 |
| [VladimirReshetnikov/ProveIt](https://github.com/VladimirReshetnikov/ProveIt) | 自然言語証明から形式化への橋渡し候補。最終証明は信頼カーネルで確認。 |
| [graph-theory-AI/graph-theory-rocq](https://github.com/graph-theory-AI/graph-theory-rocq) | Rocq の別カーネル、補題分割、有限構造の独立検証の参考。 |
| [rocq-community/fourcolor](https://github.com/rocq-community/fourcolor) | 大規模 Rocq 証明の分割・ビルド・証明証明書のワークフロー参考。四色定理自体は Ω-RH の根拠ではない。 |
| [math-comp/math-comp](https://github.com/math-comp/math-comp) | Rocq 側の有限群・代数構造。GAP の有限群計算の仕様を二重化。 |
| [rocq-community/graph-theory](https://github.com/rocq-community/graph-theory) | 有限グラフ・組合せ補題。S2/S3 の有限 toy model の検査に限定。 |
| [MizarSystem/MML](https://github.com/MizarSystem/MML) | 別形式化系での定義・定理表現の比較。未収録の保型理論があるとは仮定しない。 |
| [rocq-archive/zfc](https://github.com/rocq-archive/zfc) | 集合論的基礎の比較・メタ理論。Ω-RH に新しい公理を追加する目的では使わない。 |
| [metamath/metamath-exe](https://github.com/metamath/metamath-exe) | Metamath の独立証明チェッカー。初等論理・代数補題の小規模なクロスチェック。 |
| [metamath/set.mm](https://github.com/metamath/set.mm) | 明示的な集合論・論理導出の第二形式化先。Mathlib の保型理論を置換しない。 |
| [isabelle-prover/mirror-isabelle](https://github.com/isabelle-prover/mirror-isabelle) | Isabelle/HOL で実解析・複素解析・測度論補題を独立再構成する候補。 |
| [isabelle-prover/mirror-afp-devel](https://github.com/isabelle-prover/mirror-afp-devel) | Archive of Formal Proofs の既存理論を探索。定理名・仮定・版を照合してから利用。 |
| [google-deepmind/cryptids](https://github.com/google-deepmind/cryptids) | Lean/AI theorem proving の証明例・訓練素材。暗号の内容を Ω-RH の数学的根拠にしない。 |

### 数論・代数・統計計算

| リポジトリ | 担当 |
|---|---|
| [flintlib/flint](https://github.com/flintlib/flint) | 高速整数・多項式・数論計算。導手、局所多項式、高精度数値実験の下層候補。 |
| [sympy/sympy](https://github.com/sympy/sympy) | 記号計算。D2 の twist sign、Gamma 因子、有限 Euler 因子の検算。証明の代用にはしない。 |
| [sagemath/sage](https://github.com/sagemath/sage) | GAP/FLINT 等を束ねる実験環境。Artin 表現、有限群、保型形式、零点統計の再現 notebook。 |
| [gap-system/gap](https://github.com/gap-system/gap) | 有限群、既約指標、置換表現、共役類、有限 Artin 表現。P2 の有限例の検証。 |
| [Macaulay2/M2](https://github.com/Macaulay2/M2) | 可換環論・代数幾何・加群の有限計算。表現環や代数的関係式に限定。 |
| [Singular/Singular](https://github.com/Singular/Singular) | イデアル、Gröbner 基底、消去計算。局所パラメータの有限代数的制約の検算。 |
| [cvc5/cvc5](https://github.com/cvc5/cvc5) | SMT 制約ソルバー。有限代数・整数・有理数の制約や反例候補を探索する。RH や解析的極限定理の証明には使わない。 |
| [graphillion/graphillion](https://github.com/graphillion/graphillion) | グラフ集合の高速列挙。有限 toy model と実験用入力生成に限定。 |
| [emil79/flagmatic](https://github.com/emil79/flagmatic) | flag algebra と SDP による有限組合せ不等式探索。棄却した Weil-Gram 行列案を復活させる根拠にはしない。 |

### 数学文書・問題台帳・範囲外のもの

| リポジトリ | 担当 |
|---|---|
| [graph-theory-AI/graph-conjectures](https://github.com/graph-theory-AI/graph-conjectures) | 未解決問題の状態・出典・反例を記録する台帳設計の参考。保型 L 関数の証拠文献とは区別。 |
| [naproche/naproche](https://github.com/naproche/naproche) | 自然言語/LaTeX に近い形式で定義・初等補題を厳密化。高度な保型理論を「証明済み」と扱わない。 |
| [bbchallenge/bbchallenge-proofs](https://github.com/bbchallenge/bbchallenge-proofs) | 証明証明書・独立検証器・再現可能な計算証明の運用を参考。数学的問題自体は Ω-RH と無関係。 |
| [jeff87654/busy-beaver](https://github.com/jeff87654/busy-beaver) | Rocq/Coq の大規模計算証明の監査手法を参考。Busy Beaver の結果を Ω-RH の根拠にしない。 |
| [MeniRosenfeld/TransfiniteOrdinalCalculator](https://github.com/MeniRosenfeld/TransfiniteOrdinalCalculator) | 原則対象外。順序数演算の仕様比較に限定。 |
| [koteitan/basmat-2.x](https://github.com/koteitan/basmat-2.x) | 対象外。巨大数実装の参照に限定。解析的整数論とは混同しない。 |
| [hypcos/incremental-googology](https://github.com/hypcos/incremental-googology) | 対象外。巨大数ゲームの仕様管理の参考に限定。 |

## 2. 接続済みプラグイン／コネクタの役割

「接続済み」はツール一覧に存在する意味であり、全サービスを実行・課金枠まで確認した意味ではない。アカウント別 quota はこの接続だけでは完全には検査できないため、無料枠を超える操作は実行しない。GitHub K を唯一の正本とし、同じ内容を多数の SaaS に重複保存しない。

| Plugin / connector | Ω-RH における役割・使用境界 |
|---|---|
| GitHub | 正本。ブランチ、文書、差分、Issue/PR、CI。今回 K を実際に更新。 |
| Parallel | 最新論文・一次資料・ソフトウェア情報の web 検索・ページ抽出。無料で使える Search/Fetch を主に使用。 |
| Sider Scholar | OpenAlex 等の学術文献発見と書誌整理。検索した研究論文を証拠台帳へ。 |
| Wolfram | 記号計算、数値検算、恒等式・反例候補探索。証明そのものにはしない。 |
| Context7 | Lean/Mathlib/Rocq/Sage 等の現行 API・バージョン文書。API 名を推測で書かない。 |
| GitLab (Beta) | 将来の二次ミラー・CI・別プロバイダでのレビュー。現時点で自分の starred project は0件、K ミラーもない。Orbit は credits 消費のため使わない。 |
| Deepnote | 零点間隔・混合相関・族平均の再現可能 notebook。無料 quota を確認できる場合だけ。 |
| Notion | 既存研究ノート・文献台帳の閲覧候補。K と二重管理しない。 |
| Linear | 研究 issue/milestone 管理候補。GitHub Issues と重複するため今回未使用。 |
| Asana | 研究タスク管理候補。Linear/GitHub と重複するため今回未使用。 |
| Atlassian Rovo | Jira/Confluence の既存資料検索候補。今回未使用。 |
| Slack | 共同研究者との議論・レビュー通知。明示依頼なしに投稿しない。 |
| Automations | 新論文・進捗の定期監視。今回 monitor は作成していない。 |
| Tavily | Parallel で取得不能なページの検索バックアップ。 |
| Adobe | 論文・発表用の図版整形。数学的検証には使用しない。 |
| Canva | 研究発表用の図・スライド。発表成果物が必要な段階だけ。 |
| Figma | 定義階層・研究ワークフロー図の設計。UI が必要な場合だけ。 |
| Amplitude | アプリ利用統計。Ω-RH の数学検証には直接不要。 |
| PostHog | アプリのイベント・性能統計。数学的検証には直接不要。 |
| Malwarebytes | 外部実行ファイル・配布物 URL の評判確認。証明の正しさは判定しない。 |
| Convex | Web アプリ用バックエンド。現時点ではアプリを作らないため対象外。 |
| Floot | フルスタックアプリ構築・公開。現時点では対象外。 |
| Neon | PostgreSQL。Git 管理で足りるため現時点では対象外。 |
| Supabase | DB/Auth/Storage。バックエンドが不要なため対象外。 |
| Vercel | 文書サイト・Web アプリのデプロイ。GitHub Markdown を先に正本とする。 |
| files | 会話添付・Library 資料の検索・引用。今回、対象添付はなし。 |
| Plugin Management | 接続・利用可能機能の確認。個別課金を生む接続や操作は避ける。 |

## 3. 実際の分業フロー

1. **文献・主張監査:** Parallel と Sider Scholar が出典を探し、定理・予想・ヒューリスティック・プレプリントを分ける。
2. **定義と反例の監査:** Wolfram / SymPy で符号、局所因子、導手、簡単な恒等式を検算する。
3. **有限群・Artin:** GAP で有限 Galois 群と指標を計算し、Sage で再現し、Lean/MathComp で有限例を形式化する。
4. **代数計算:** FLINT / Singular / Macaulay2 が有限多項式・環論計算を担当する。
5. **形式証明:** Mathlib4 を主系、Rocq/MathComp と Isabelle/AFP を独立チェック系とする。LeanDojo-v2 / ProveIt は候補生成に限定。
6. **統計実験:** Sage / FLINT / Deepnote で有限高さの零点間隔・混合相関・族平均を実験する。実験は S1–S3 の証明ではない。
7. **統合:** 結果・出典・仮定・未解決事項を K に集約し、CI と review で監査する。

## 4. 証拠ラベル

- **PROVED:** 査読済み文献の定理、または信頼カーネルで検証された証明。
- **PREPRINT:** プレプリントの主張。査読済み定理と同一視しない。
- **CONJECTURE:** 未解決予想。
- **HEURISTIC:** ランダム行列予測・数値的類推。
- **COMPUTED:** 有限範囲・有限精度の再現可能な計算。
- **FORMALIZED_ASSUMPTION:** 未証明入力として形式系に置いた仮定。

**禁止:** sorry/admit/不許可 axiom/仮定のすり替え/未検証の LLM 生成証明を PROVED と報告しない。
