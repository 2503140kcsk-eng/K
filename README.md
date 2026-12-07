# Ξ-RH / Ω-RH — 普遍零点剛性から三位一体剛性へ

> 零点・素点・モチーフが三位一体で剛い。零点は線上で最大限 generic、素数側は一様に等分布、モチーフは全て自動的で、しかも超越数論的にも独立。

このリポジトリは Ω-RH の定義・Lean 形式化基盤を継承し、Ξ-RH の追加予想・厳密仕様・研究分担・参考文献台帳を管理する。未解決予想を証明済みと主張しない。

## 仕様

- [Ξ-RH 厳密仕様 v1.0.0（日本語）](docs/XI_RH_SPEC_JA.md)
- [Ξ-RH 形式化・検証ロードマップ](docs/XI_RH_FORMALIZATION_ROADMAP_JA.md)
- [Ξ-RH 研究分担表・無料利用境界](docs/XI_RH_RESEARCH_AND_TOOL_ROLES_JA.md)
- [Ξ-RH 文献・証拠台帳](docs/XI_RH_REFERENCES.md)
- [Ω-RH 厳密仕様 v1.0.2（日本語）](docs/OMEGA_RH_SPEC_JA.md)
- [Ω-RH 形式化・ProofAudit ロードマップ](docs/FORMALIZATION_ROADMAP_JA.md)
- [Ω-RH 既存文献台帳](docs/REFERENCES.md)

## Ξ-RH の階層

\[
\Xi_0=\Omega\text{-RH},\quad
\Xi_1=\Xi_0\land(M),\quad
\Xi_2=\Xi_1\land(ST),\quad
\Xi_3=\Xi_2\land(V),\quad
\Xi_4=\Xi_3\land(B),\quad
\Xi_5=\Xi_4\land(I^+),\quad
\Xi_6=\Xi_5\land(SC)=:\Xi\text{-RH}.
\]
任意の構成枝は \(\Xi_H=\Xi_6\land(H)\)。

## 研究状態の読み方

- **PROVED:** 明記した仮定・対象で証明済み。
- **CONDITIONAL:** 他の命題を仮定したときの帰結。
- **CONJECTURE:** 未解決予想。
- **HEURISTIC:** ランダム行列等の発見的予測。
- **PREPRINT:** 未査読の研究稿。
- **COMPUTED:** 有限精度・有限範囲の再現可能計算。
- **FORMALIZED_ASSUMPTION:** 形式系に未証明仮定として入力した命題。

Ξ-RH の M / ST / V / B / I⁺ / SC / H は研究目標であり、現時点で証明済みではない。Lean に定義・条件付き補題を追加しても、未解決予想そのものの証明とはならない。

## ブランチ運用

Ξ-RH は Ω-RH の作業ブランチを親として別ブランチで管理する。Ω-RH の既存 Draft PR を勝手にマージせず、Ξ-RH の文書仕様も main へ直接混ぜない。各 PR で差分・CI・公理監査を個別に確認する。
