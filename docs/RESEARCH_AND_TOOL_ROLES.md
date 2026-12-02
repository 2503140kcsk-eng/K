# Ω-RH 研究体制・ツール分担表

**方針:** K を唯一の正本（canonical source of truth）とする。外部の Star 済みリポジトリを無断で変更したり、無関係なプロジェクトへ Issue を作成したりしない。以下は担当機能の割当であり、各外部リポジトリに作業を投入したという意味ではない。

## 1. 実行環境とアクセス上の制約

- GitHub 2503140kcsk-eng/K は公開 MIT リポジトリ。default branch は main、作業時点で README と LICENSE のみ。GitHub 接続は push/admin 権限を返した。
- 作業ブランチ feat/omega-rh-spec-v1 を main から分岐し、Ω-RH の定義を追加する。
- GitHub の公開 Star API で取得できた一覧は30リポジトリ、page 2 は空。取得コンテンツの cache acquisition timestamp は 2026-11-09 と表示されたため、2026-11-09 以降の新しい Star、非公開 Star は完全性を保証できない。以下は「取得できた公開 Star 30件」の一覧である。
- GitLab では starred=true の個人プロジェクトは0件。K という名前の検索は無関係な他人のプロジェクトを多数返した。したがって他人の K は触らない。GitLab は後日、ユーザー自身のミラーが作られた場合のみ CI・二次レビューに使う。
- Parallel の web_search / web_fetch と Sider Scholar の OpenAlex 検索を使い、課金・クレジット消費が明示された機能は避ける。GitLab Orbit は GitLab Credits を消費する説明があるため使わない。
- 各外部サービスのアカウント別 quota・有料枠はこの接続だけでは完全には検査できない。「無料枠で使える」と確認できない操作は実行せず、ユーザーの個別課金を発生させない方針とする。

## 2. Star 済み公開リポジトリ30件の担当

### A. 形式証明・証明ライブラリ

| Star 済み repository | Ω-RH での役割 | 境界・禁止事項 |
|---|---|---|
| [leanprover-community/mathlib4](https://github.com/leanprover-community/mathlib4) | 主形式化基盤。複素解析、ガンマ関数、Dirichlet L 関数、測度論、確率測度、点測度の型と定理を Lean で定義・証明する。 | Mathlib に存在しない Langlands/GL_n 理論を既存 API のように扱わない。 |
| [lean-dojo/LeanDojo-v2](https://github.com/lean-dojo/LeanDojo-v2) | Mathlib の定理検索、補題候補・tactic 候補の探索、Lean proof workflow の自動評価。 | 生成された証明は Lean kernel で検証する。モデル出力を証明として採用しない。 |
| [VladimirReshetnikov/ProveIt](https://github.com/VladimirReshetnikov/ProveIt) | 自然言語の証明記述から形式化への橋渡し候補。定義・補題の候補生成と説明整合性チェック。 | 最終的な正しさは Lean/Rocq 等の信頼カーネルで判定。 |
| [graph-theory-AI/graph-theory-rocq](https://github.com/graph-theory-AI/graph-theory-rocq) | Rocq の別カーネルによる形式化プロセス、補題分割、依存関係管理の参考。有限構造のテスト補題を独立検証する。 | グラフ理論の証明を解析的整数論の証明と取り違えない。 |
| [rocq-community/fourcolor](https://github.com/rocq-community/fourcolor) | 大規模 Rocq 証明の分割・ビルド・再現可能性のベンチマーク。 | 四色定理の結果自体は Ω-RH の証拠ではない。 |
| [math-comp/math-comp](https://github.com/math-comp/math-comp) | Rocq 側の有限群・代数構造・有限和の基盤。GAP が出す有限群計算の形式仕様を二重化する。 | 無限次元解析や保型表現の一般定理を提供するものではない。 |
| [rocq-community/graph-theory](https://github.com/rocq-community/graph-theory) | 有限グラフ・組合せ構造の検証。S2/S3 の有限 toy model や combinatorial lemma のみを検査する。 | 零点統計の極限定理を有限グラフの実験で証明したと主張しない。 |
| [MizarSystem/MML](https://github.com/MizarSystem/MML) | 定義・定理の別形式化系での表現可能性、数学記法・ライブラリ構造の比較。 | 完備 L 関数や Langlands 理論が MML に存在すると仮定しない。 |
| [rocq-archive/zfc](https://github.com/rocq-archive/zfc) | 集合論的基礎の比較・独立性に関するメタ理論の参照。 | Ω-RH の証明に ZFC 公理を追加して難易度や対象を変えない。Lean の標準基礎を主に用いる。 |
| [metamath/metamath-exe](https://github.com/metamath/metamath-exe) | Metamath 証明ファイルの独立チェッカー。最小論理・初等代数の小さな補題のクロスチェック。 | 解析・保型表現に関する大規模ライブラリがあると仮定しない。 |
| [metamath/set.mm](https://github.com/metamath/set.mm) | 明示的な集合論・論理導出を必要とする小補題の第二形式化先。 | Mathlib の保型理論を置換する基盤とはしない。 |
| [isabelle-prover/mirror-isabelle](https://github.com/isabelle-prover/mirror-isabelle) | Isabelle/HOL で実解析・複素解析・測度論の補題を独立に再構成する候補。 | まず AFP/Isabelle 側に必要な定理が存在するか確認し、存在しない API を捏造しない。 |
| [isabelle-prover/mirror-afp-devel](https://github.com/isabelle-prover/mirror-afp-devel) | Archive of Formal Proofs の関連理論探索。解析的整数論の定理が見つかった場合のクロスチェック。 | 理論名・バージョン・証明済み範囲を確認してから利用する。 |
| [google-deepmind/cryptids](https://github.com/google-deepmind/cryptids) | Lean の証明例・AI theorem proving の実験用コーパス。 | cryptography の内容や例題を Ω-RH の数学的根拠として扱わない。 |

### B. 数値・記号・代数計算

| Star 済み repository | Ω-RH での役割 | 境界・禁止事項 |
|---|---|---|
| [flintlib/flint](https://github.com/flintlib/flint) | 高速整数・多項式・数論計算。高精度計算の下層候補として、導手、局所多項式、数値近似の再現性を確保する。 | 数値近似の零点は厳密な零点証明ではない。 |
| [sympy/sympy](https://github.com/sympy/sympy) | 記号計算と式の簡約。D2 の twist sign、Gamma 因子、有限個の局所因子の代数計算を独立にテストする。 | SymPy の simplify 結果は解析的証明ではない。 |
| [sagemath/sage](https://github.com/sagemath/sage) | GAP/FLINT/SymPy 等を束ねる実験環境。Artin 表現、有限群、保型形式の小規模例、零点数値実験を再現可能な notebook にする。 | 実験結果を予想の証明や反例と誤認しない。 |
| [gap-system/gap](https://github.com/gap-system/gap) | 有限群、既約指標、置換表現、共役類、Artin 表現の有限群側を計算。P2 の有限 Galois 群 toy model に使う。 | 任意の数体に対する強 Artin 予想を計算で証明できるわけではない。 |
| [Macaulay2/M2](https://github.com/Macaulay2/M2) | 可換環論・代数幾何・加群の有限計算。表現環や代数的関係式が具体化した場合に補助する。 | L 関数の零点位置や GUE 統計の証明には直接使わない。 |
| [cvc5/cvc5](https://github.com/cvc5/cvc5) | SMT solver for finite algebraic, integer and rational constraints and counterexample search; not a proof engine for RH or analytic limits. |
| [Singular/Singular](https://github.com/Singular/Singular) | 多項式イデアル、Gröbner 基底、消去計算。有限次元表現・局所パラメータの代数的制約が得られた場合の検算。 | 有限代数計算を無限素点・解析接続の証明へ拡張しない。 |
| [MeniRosenfeld/TransfiniteOrdinalCalculator](https://github.com/MeniRosenfeld/TransfiniteOrdinalCalculator) | 原則対象外。順序数演算の仕様比較に限る。 | Ω-RH の零点統計・保型理論との数学的接続を主張しない。 |
| [graphillion/graphillion](https://github.com/graphillion/graphillion) | グラフ集合の高速列挙。S2/S3 の有限 toy model や独立性検定器のテストデータ作成。 | 有限グラフの統計を sine-kernel 極限の証明に代用しない。 |
| [emil79/flagmatic](https://github.com/emil79/flagmatic) | flag algebra と SDP を用いる組合せ論的な不等式探索。有限モデルに現れる正値性・相関境界の探索に限定。 | 破棄した Weil-Gram 行列案を復活させる根拠にはしない。 |

### C. 数学テキスト・問題管理・周辺実験

| Star 済み repository | Ω-RH での役割 | 境界・禁止事項 |
|---|---|---|
| [graph-theory-AI/graph-conjectures](https://github.com/graph-theory-AI/graph-conjectures) | 開問題の状態・出典・反例を明記するカタログ形式の参考。Ω-RH 内の未解決事項レジストリ設計に使う。 | グラフ理論の問題一覧は保型 L 関数の文献根拠ではない。 |
| [naproche/naproche](https://github.com/naproche/naproche) | 自然言語／LaTeX に近い形で定義・初等補題を厳密化し、形式化前の曖昧さを減らす。 | Naproche が扱えない高度な保型理論を自然言語で「証明済み」と扱わない。 |
| [bbchallenge/bbchallenge-proofs](https://github.com/bbchallenge/bbchallenge-proofs) | 証明証明書、検証器、再現可能な計算証明のワークフローを参考にする。 | Busy Beaver の結果は Ω-RH と無関係。 |
| [jeff87654/busy-beaver](https://github.com/jeff87654/busy-beaver) | Rocq/Coq の大規模計算証明の証明書・監査手法を参考にする。 | 巨大数・計算量境界を Ω-RH の難易度根拠に混ぜない。 |
| [koteitan/basmat-2.x](https://github.com/koteitan/basmat-2.x) | 対象外。googology の実装例として区別を維持する。 | 大きな数の構成と解析的整数論の難しさを同一視しない。 |
| [hypcos/incremental-googology](https://github.com/hypcos/incremental-googology) | 対象外。計算可能な巨大数ゲームの仕様・状態管理の参考に限定。 | Ω-RH の証明・数値実験へ投入しない。 |

## 3. 接続済みプラグイン／コネクタの分担

ここでいう「役割」はこのプロジェクトでの担当である。すべてのアプリを実行したという意味ではない。GitHub を唯一の正本にし、二重管理を避ける。

| Plugin / connector | 担当 | このタスクでの扱い |
|---|---|---|
| **GitHub** | 正本、ブランチ、定義書、Issue、PR、差分、CI | 今回実際に K を読み取り、独立ブランチへ定義書を追加 |
| **Parallel** | 最新論文・一次資料・ソフトウェア状態の検索とページ抽出 | web_search / web_fetch を使用。Research タスク（接続必須）や有料機能は避ける |
| **Sider Scholar** | OpenAlex / 学術文献の発見、論文の書誌・関連研究の整理 | OpenAlex 検索を使用。arXiv API の一部呼出しは 403 だったため Parallel で再確認 |
| **Wolfram** | 記号計算・数値検算・恒等式の反例探索 | D2 の twist 指数・符号などの計算検証。証明の代用品にはしない |
| **Context7** | Lean/Mathlib/Rocq/Sage 等の現行 API・バージョン文書 | Mathlib の文書検索を実施。今回の query では Gamma recurrence の資料だけが返ったので、L-function API はソースコードを別途照合 |
| **GitLab (Beta)** | 将来の二次ミラー、CI、別プロバイダでのレビュー | 個人 Star プロジェクト0件を確認。K ミラーは存在しないため作成・変更していない。Orbit は credits 消費のため使わない |
| **Deepnote** | 高さ窓・零点間隔・低零点族統計の再現可能 notebook | 無料 quota を確認できる接続・環境に限り使用。計算値は証明と分離 |
| **Notion** | 長期研究ノート・文献台帳の閲覧候補 | K を正本とするため、今回新規ページは作らない |
| **Linear** | 研究 issue / milestone の管理候補 | GitHub Issues と重複するので未使用 |
| **Asana** | 研究タスクの担当・期限管理候補 | Linear/GitHub と重複するので未使用 |
| **Atlassian Rovo** | Jira/Confluence の既存資料の検索候補 | K の管理先としては使用しない |
| **Slack** | 共同研究者への議論・レビュー通知 | 明示的な送信依頼があるまで投稿しない |
| **Automations** | 新論文・特定の進捗を定期監視 | 今回は定期通知を作成していない |
| **Tavily** | Parallel が取得できないページの検索バックアップ | Parallel を主系とし、必要時だけ利用 |
| **Adobe** | 論文・研究発表用の図版の整形 | 数学的内容の検証には使わない |
| **Canva** | 研究発表用の図・スライド・ポスター | 必要な発表成果物ができた段階でのみ使用 |
| **Figma** | 定義階層や研究ワークフローの図式化 | ソフトウェア UI が必要な場合だけ使用 |
| **Amplitude** | 開発アプリの利用統計 | Ω-RH は解析研究なので対象外 |
| **PostHog** | アプリのイベント・性能統計 | Ω-RH の数学的検証には不要 |
| **Malwarebytes** | 外部実行ファイル・配布物の URL 評判確認 | ソースの数学的妥当性は検査しない |
| **Convex** | Web アプリ用バックエンド | データベース／アプリを作らないため対象外 |
| **Floot** | フルスタックアプリ構築・公開 | Ω-RH の研究基盤にホスティングを追加しない |
| **Neon** | PostgreSQL データベース | 文献・証明データは Git 管理で十分なため対象外 |
| **Supabase** | DB/Auth/Storage | バックエンドが不要なため対象外 |
| **Vercel** | Web アプリ・文書サイトのデプロイ | まず GitHub Markdown を正本とし、公開サイトは必要になるまで作らない |
| **files** | 会話アップロード・ライブラリ資料の検索・引用 | 今回は添付資料がないため未使用 |
| **Plugin Management** | 接続状態・利用可能なプラグイン機能の確認 | 無料枠を超える接続や課金操作を選ばない |

## 4. 実際の研究分業フロー

1. **数学的主張・出典:** Parallel と Sider Scholar が一次資料を探し、主張ごとに theorem / conjecture / heuristic / preprint を分類する。
2. **定義の監査:** Wolfram / SymPy が符号・局所因子・導手・簡単な恒等式を計算検算し、反例候補を列挙する。
3. **有限群・Artin:** GAP が有限 Galois 群・指標・置換表現を計算し、Sage が再現可能な検算をまとめる。Rocq/MathComp と Lean で小規模例の仕様を形式化する。
4. **代数計算:** FLINT / Singular / Macaulay2 が局所多項式や有限代数計算を担当する。
5. **形式証明:** Mathlib4 が主系、Rocq/MathComp と Isabelle/AFP を独立チェック系とする。LeanDojo-v2 / ProveIt は候補生成のみ。
6. **統計実験:** Sage / FLINT / Deepnote で零点間隔・混合相関・族平均の数値実験を実施する。ただし実験は S1–S3 の証明ではない。
7. **統合・監査:** GitHub 上の K に定義・出典・未解決事項・検査結果を集約し、CI と review で追跡する。

## 5. 証拠ラベル

各成果は必ず次のいずれかで登録する。

- **PROVED:** 査読済み文献の定理、または信頼カーネルで検証された証明。
- **PREPRINT:** プレプリントの主張。査読済み定理と混同しない。
- **CONJECTURE:** 明示された未解決予想。
- **HEURISTIC:** ランダム行列・数値実験・物理的類推。
- **COMPUTED:** 有限精度・有限範囲の再現可能な計算。
- **FORMALIZED_ASSUMPTION:** 未証明入力として Lean/Rocq に置いた仮定。定理として報告しない。

**原則:** sorry、axiom、仮定のすり替え、未検証の生成証明を PROVED に分類しない。
