# 法 7 と固有格子から出る srg(99,14,1,2) の必要条件

作成: 2026-12-04。台帳 (`CLAIMS.yaml`) には未登録の作業ノート。目標の存在・非存在は何も決まらない（verdict は UNKNOWN のまま）。新規性の主張はしない。

## 0. 要約

$A$ を $A^2 = 12I - A + 2J$ を満たす 99 次の隣接行列とする。固有値は $14,\ 3\ (\text{重複度 }54),\ -4\ (\text{重複度 }44)$。

台帳の `C-TARGET-MODULAR-RANKS` は $\operatorname{rank}_{\mathbb F_2}A=54$、$\operatorname{rank}_{\mathbb F_3}A=45$、$\operatorname{rank}_{\mathbb F_2}(27I-9A+J)=44$ を確定値として記録している。法 7 だけは事情が違う。$3 \equiv -4 \pmod 7$ なので二つの固有値が潰れ、$\operatorname{rank}_{\mathbb F_7}(A-3I)$ はパラメータだけでは決まらない。このノートはその自由度 $a$ を調べる。

$$a := \operatorname{rank}_{\mathbb F_7}(A-3I+3J) = \operatorname{rank}_{\mathbb F_7}(A-3I) - 1 .$$

| 主張 | 根拠 |
|---|---|
| (R1) $\det K = 9\cdot 7^{a}$、$\det K'' = 11\cdot 7^{a}$（$K, K''$ は $-4$, $3$ の整数固有格子） | 手計算の証明（§2, §3）＋既知グラフ 11 個で同型の命題を数値検算。Lean（§17, §18.2） |
| (R2) $a$ は偶数で $2 \le a \le 42$。$\mathbb F_7$ 上の誘導二次形式は非分裂型 | Milgram の公式（§4）。公式の実装は既知グラフで検算。Lean（§17, §18.4。下限は (R4) の 16） |
| (R3) $-4$ の整数固有ベクトルのノルムは 14 以上。14 になるのは「複葉面 (7,4,2) 配置」のときだけ | 手計算の証明（§5）。Lean（§9, §18.7） |
| (R4) $a \ge 16$。したがって $a \in \{16,18,\dots,42\}$、$\operatorname{rank}_{\mathbb F_7}(A-3I) \in \{17,19,\dots,43\}$ | (R1)(R3) と Blichfeldt の評価。Lean（§18.5, §18.6） |
| (R4′) $a\ge18$、ノルム上限は 44 でなく 42 | (R4)(R5) の Blichfeldt を球充填の線形計画上界 $\gamma_{44}\le6.335$ に置き換えた場合。この上界は数値計算によるもので、厳密な証明書を私は確認していない（§5 末尾）。Lean では上界を仮定とした条件付きの定理（§18.6） |
| (R5) どの目標グラフにも、ノルムが 14 以上 44 以下の $-4$ 整数固有ベクトルと、ノルム 36 以下の $3$ 整数固有ベクトルがある | (R1)(R2) と Blichfeldt の評価。Lean（§18.6） |
| (R7) $a \ge 28$。したがって $a \in \{28,30,\dots,42\}$、$\operatorname{rank}_{\mathbb F_7}(A-3I) \in \{29,31,\dots,43\}$ | $K^*=P\mathbb Z^{99}$ の短いベクトル（台 4 以下）を入れた Poisson 和公式の線形計画限界（§19）。Lean（§19.5） |
| (R7′) $a \ge 30$。したがって $a \in \{30,32,\dots,42\}$、$\operatorname{rank}_{\mathbb F_7}(A-3I) \in \{31,33,\dots,43\}$ | 同じ方法で台 5 まで使う（§19）。Lean（§19.10） |
| (R7″) $a \ge 32$。したがって $a \in \{32,34,\dots,42\}$、$\operatorname{rank}_{\mathbb F_7}(A-3I) \in \{33,35,\dots,43\}$ | $K$ の指数 3 の拡大格子 $\Lambda$ に Poisson 和公式を 2 回使う恒等式（Gauss 和も保型形式も使わない）と、ノルム 14 のベクトルの個数の上界 $\binom{99}3$、台 5 までの双対ベクトル（§21）。Lean（§21.5） |
| (R8) $a \ge 34$。したがって $a \in \{34,36,38,40,42\}$、$\operatorname{rank}_{\mathbb F_7}(A-3I) \in \{35,37,39,41,43\}$ | $K$ の指数 3 の拡大格子 $\Lambda$（行列式 $7^a$、レベル 7）のテータ級数が 15 次元の空間 $M_{22}(\Gamma_0(7))$ に入ることと、ノルム 14・16 のベクトルの個数の上界（§20）。**計算機援用で、Lean では未検証。** 保型形式の古典的な定理に依存する |
| (R6) 目標グラフの任意の誘導部分グラフ $H$ は $\operatorname{rank}_{\mathbb F_7}(H-3I+3J)\le 42$、$\operatorname{rank}_{\mathbb F_7}(H-3I)\le 43$ | (R2) と小行列の階数。Lean（§18.6） |

**2026-12-04 の追加（§19）.** (R4) の $a\ge16$ は (R7) の $a\ge28$、さらに (R7′) の $a\ge30$ に改良された（どちらも Lean で検証済み）。(R4′) は (R7) に含まれ、数値的な上界 $\gamma_{44}\le6.335$ への依存は無くなった。(R1)(R2) と $a\ge24$ までの下界には独立な先行結果がある（§19.9）。

**同日の追加（§20）.** $K$ を指数 3 で含む偶格子 $\Lambda$ を使うと、$a=30$ と $a=32$ も排除できる（(R8)）。こちらは有理数の厳密計算による証明書つきだが、Lean では検証していない。

**同日の追加（§21）.** (R8) のうち $a=30$ の排除は、保型形式を使わない形に直して Lean で検証した（(R7″)、`Conway99T.thirtytwo_le_rankSeven`）。$a=32$ の排除（ノルム 16 のベクトルの個数の上界が要る）は Lean では未検証のままである。

**同日の追加（§22）.** 7 以外の法（2, 3, 11）と、法 2・3・7 の符号に対する MacWilliams 恒等式の線形計画を調べた。法 2・3 では矛盾は出ず、法 7 でも最大で $a\ge32$ までしか出ない（否定的な結果、§22）。

**同日の追加（§23）.** ノルム 16 の $(-4)$-整数固有ベクトルは高々 6930 個であることを Lean で検証した（`Conway99.card_norm_sixteen_le`）。これで $a=32$ の排除に必要なノルム 14 の個数の上界は 22407 から 43902 に緩んだが、$a=32$ の排除そのものは Lean では未検証のままである。

**Lean で検証済みの範囲**（§9, §16–§19, §21）: (R1)〜(R7″) のすべて。すなわち $K$, $K''$ は偶・正定値で階数 44, 54、$\det K=9\cdot7^a$、$\det K''=11\cdot7^a$、判別群は $\mathbb Z/9\oplus(\mathbb Z/7)^a$ と $\mathbb Z/11\oplus(\mathbb Z/7)^a$、$a$ は偶数で $32\le a\le42$、$\mathbb F_7$ 上の誘導形式は非分裂型、$\min K\ge14$（等号時の配置の構造を含む）、$\min K''\ge12$、$\min K\le44$、$\min K''\le36$、誘導部分グラフの階数の上限 42 と 43。補題 1・2、定理 3・4、系 5、§5 の表、§5 の補足と §11 の配置の構造も入っている。(R4′) は「$(\min K)^{44}\le6.335^{44}\det K$ を仮定すれば」という条件付きの定理としてだけ検証した（線形計画上界そのものは Lean では未証明）。数値検算（§7, §10, §14）、SAT 探索（§12, §13）、文献調査（§15）は Lean の対象外である。残っている未形式化の箇所は §18.10 に列挙した。

(R1)〜(R6) はすべて私（Claude）の導出で、人による独立な査読は受けていない。Lean による検証は「形式化した主張文が公理 `propext, Classical.choice, Quot.sound` だけから証明できる」ことを保証するもので、主張文と定義（`IsSRGWith`、`eigenLattice`、`rankSeven` など）が意図どおりであることは私が読んで確認した範囲にとどまる。数値検算は「一般の強正則グラフで同じ形の命題が成り立つこと」と「実装の符号規約」を確かめたもので、99 頂点のグラフそのものを計算したわけではない（グラフが無いので不可能）。

## 1. 記号

$\mathbf 1$ は全成分 1 のベクトル、$V_\theta$ は $A$ の固有値 $\theta$ の固有空間。

$$K := V_{-4}\cap\mathbb Z^{99}\ (\text{階数 }44),\qquad K'' := V_{3}\cap\mathbb Z^{99}\ (\text{階数 }54).$$

どちらも $\mathbf 1$ に直交するので、$x\cdot x \equiv \sum_i x_i = 0 \pmod 2$ より**偶格子**である。固有空間への直交射影は

$$P = \frac{3I-A}{7}+\frac{J}{63},\qquad P'' = \frac{A+4I}{7}-\frac{2J}{77},\qquad P+P''+\frac{J}{99}=I .$$

対角成分は $P_{uu}=\tfrac49$、$P''_{uu}=\tfrac6{11}$。$\mathbb Z^{99}$ がユニモジュラーで $K$ が原始的なので、双対格子は $K^{*}=P\,\mathbb Z^{99}$、$K''^{*}=P''\mathbb Z^{99}$ である。

$\mathbb F_7$ 上では次の二つの行列を使う。

$$M := A-3I \equiv A+4I,\qquad N := A-3I+3J .$$

$M^2 = 21I-7A+2J \equiv 2J$、$N^2 = 21I - 7A + 959J \equiv 0 \pmod 7$ である（$959 = 7\cdot137$）。

## 2. 判別群

**補題 1.** $K^{*}/K \cong \mathbb Z/9 \oplus (\mathbb Z/7)^{a}$、$K''^{*}/K'' \cong \mathbb Z/11\oplus(\mathbb Z/7)^{a}$（同じ $a$）。

*証明.* $63P$ は整数行列なので $K^*/K$ の位数は $3$ と $7$ のべき。$7P = 3I-A+J/9$ は 7 で局所化すると整なので、7 部分は 7 倍で消える（基本可換群）。これを $(\mathbb Z/7)^a$ と書く。3 部分は $Px \equiv \tfrac{\sum x}{63}\mathbf 1$（$3$ 進整数ベクトルを法として）なので巡回群で、$Pe_u$ が生成する。ノルム $P_{uu}=4/9$ は $\tfrac13\mathbb Z_{(3)}$ に入らないから位数はちょうど 9。

$K''$ も同様で、11 部分は $P''e_u$（ノルム $6/11$）が生成する位数 11 の巡回群、7 部分は $(\mathbb Z/7)^{a''}$。$K''\oplus\mathbb Z\mathbf 1$ の原始包は $K^{\perp}$ で $\det K^\perp=\det K$。指数を $m$ とすると $99\cdot 11\cdot 7^{a''} = m^2\cdot 9\cdot 7^{a}$。商 $K^\perp/(K''\oplus\mathbb Z\mathbf 1)$ は $\mathbb Z\mathbf 1$ の判別群 $\mathbb Z/99$ に埋め込めるので $m\mid 99$、よって $m=11$、$a''=a$。∎

## 3. 7-階数との関係

$R=\mathbb Z_{(7)}$、上線は法 7 の還元を表す。$K$ は原始的なので $\bar K\subset\mathbb F_7^{99}$ は 44 次元、$\bar K''$ は 54 次元。

**補題 2.**
1. $\ker \bar M = \bar K+\bar K''$、$\ \operatorname{rank}_{\mathbb F_7}(A-3I) = a+1$。
2. $\ker \bar N = \bar K+\bar K''+\mathbb F_7\mathbf 1$、$\ \operatorname{rank}_{\mathbb F_7} N = a$。
3. $\operatorname{im}\bar N = \bar K\cap\bar K''$。これは長さ 99、次元 $a$ の**自己直交** $\mathbb F_7$ 符号で、どの語も $-4$ の整数固有ベクトルの還元であり、同時に $3$ の整数固有ベクトルの還元でもある。

*証明.* $x\in R^{99}$ を $x = Px + P''x + c\mathbf 1$（$c=\sum x/99$）と分解すると $Mx = 7P''x + 18c\,\mathbf 1$。$Mx\in 7R^{99}$ なら $\mathbf 1$ との内積から $c\in 7R$、すると $P''x\in R^{99}\cap K''^*_R = K''_R$、さらに $Px\in K_R$。逆も明らか。よって $\ker\bar M=\bar K+\bar K''$。

$K_R\oplus K''_R\oplus R\mathbf 1$ の $R^{99}$ での指数は $\sqrt{9\cdot 7^a\cdot 11\cdot 7^a\cdot 99}$ の 7 部分 $=7^{a}$ で、商は 7 倍で消える。したがって像 $\bar K+\bar K''+\mathbb F_7\mathbf 1$ は $99-a$ 次元。$\mathbf 1$ は成分和が $99\equiv1\ne0$ なので $\bar K+\bar K''$ に入らず、$\dim(\bar K+\bar K'')=98-a$。これで 1 が出る。

2: $N$ は $K, K'', \mathbf 1$ を法 7 で消す（$N\mathbf 1 = 308\cdot\mathbf 1$、$308=7\cdot44$）。逆に $\bar N x=0$ なら $\bar M(x-(\textstyle\sum x)\mathbf 1)=0$ が直接計算で分かる。3: $K\perp K''$ より $\bar K\cap\bar K''$ は $\ker\bar N$ に直交し、次元は $44+54-(98-a)=a$ で $\operatorname{im}\bar N=(\ker\bar N)^\perp$ の次元に等しい。自己直交性は $N^2\equiv0$ から。∎

補足（7 部分についての結論は Lean で検証済み、§18.3）。$A+4I$ の Smith 標準形の 7 部分は「7 で割れない因子が $a+1$ 個、ちょうど 7 で割れる因子が $54-a$ 個、0 が 44 個」になる（非零不変因子の積が $18\cdot7^{54}/\det K = 2\cdot 7^{54-a}$ であることから）。

## 4. Milgram の公式から出る制約

正定値偶格子 $\Lambda$（階数 $n$）の判別形式 $(D,q)$、$q(x)=x\cdot x \bmod 2$ について

$$\frac{1}{\sqrt{|D|}}\sum_{x\in D}e^{\pi i\,q(x)} = e^{2\pi i\,n/8}.$$

左辺は素数ごとの部分 $D_p$ の積 $\prod_p\gamma_p$ に分かれる。

- $K$ の 3 部分: $\mathbb Z/9$、$q(kg)=4k^2/9$。$\gamma_3=\tfrac13\sum_{k}e^{2\pi i\,2k^2/9}=1$。
- $K$ の 7 部分: $D_7$ 上の $\mathbb F_7$ 値対称形式 $T(x,y)=7\,b(x,y)$ を対角化して $\gamma_7 = i^{\,a}\left(\tfrac{2}{7}\right)^{a}\left(\tfrac{\det T}{7}\right) = i^{\,a}\,\varepsilon$、$\ \varepsilon:=\left(\tfrac{\det T}{7}\right)$。
- 右辺: $n=44$ で $e^{11\pi i}=-1$。

よって $i^{\,a}\varepsilon=-1$。$K''$ 側（$n=54$、$\gamma_{11}=i$、7 部分は符号が反対の形式）からも同じ式が出る。

**定理 3.**
1. $a$ は偶数。
2. $a\equiv0\pmod 4$ なら $\det T$ は非平方、$a\equiv2\pmod4$ なら平方。どちらの場合も $(-1)^{a/2}\det T$ は非平方、つまり $T$ は**非分裂型**（Witt 指数 $a/2-1$）の二次空間である。
3. $a\ne0$、$a\ne44$。

*証明.* 1, 2 は $i^a\varepsilon=-1$ と $\left(\tfrac{-1}{7}\right)=-1$ から。$a=0$ なら空の形式で $\varepsilon=+1$、矛盾。$a=44$ なら 7 進で $K=7K^*$ となり、$T$ の行列式は $7^{44}/\det K = 1/9$（平方）なので $\varepsilon=+1$。しかし $44\equiv0\pmod4$ は $\varepsilon=-1$ を要求する。∎

$T$ を具体的に書くと、生成元を $9Pe_u$ に取ったとき $T \equiv 3N \pmod 7$。つまり $T$ は $N=A-3I+3J$ が $\mathbb F_7^{99}/\ker\bar N$ に誘導する形式と（平方倍を除き）同じもので、隣接行列から直接計算できる。

Milgram の公式は Conway–Sloane の oddity 公式と同じ内容で、局所データから種 (genus) が存在するための大域条件はこれだけである。したがって判別形式の局所理論だけからは、これ以上 $a$ を絞れないはずである（各 $a$ について種の存在を個別に確かめてはいない）。

## 5. 最短ベクトル

**定理 4.** $x\in K\setminus\{0\}$ なら $x\cdot x\ge 14$。等号は次の配置のときに限る: 7 頂点の独立集合 $S_+$, $S_-$ があり、$S_+\cup S_-$ の誘導部分グラフが 2-(7,4,2) デザイン（複葉面、Fano 平面の補デザイン）の接続グラフで、$x=\mathbf 1_{S_+}-\mathbf 1_{S_-}$。このとき外側の 85 頂点のうち 70 個は $S_+$, $S_-$ にちょうど 1 個ずつ隣接点を持ち、残り 15 個は 1 つも持たない。

*証明.* $Ax=-4x$ は各頂点 $u$ で $\sum_{w\sim u}x_w=-4x_u$ を意味し、$\sum x=0$ も従う。使うグラフの性質は「相異なる 2 頂点の共通隣接点は 2 個以下」だけ。

- $|x_u|\ge3$ の成分があれば、隣接点の和が $\mp12$ 以上の絶対値を要し、ノルムは $9+12$ 以上。
- 最大絶対値が 2 で $x_u=2$ のとき、隣接点の和は $-8$。隣接点に使えるノルムは 10 以下なので、可能な取り方は「$-1$ が 8 個」（残り予算 2 では $\sum x=0$ にできない）、「$-1$ が 9 個と $+1$ が 1 個」（$\sum x=-6$）、「$-2$ が 1 個と $-1$ が 6 個」（$\sum x=-6$）の三つで、どれも不可能。
- 成分が $0,\pm1$ のとき。$S_\pm=\{x=\pm1\}$、$|S_+|=|S_-|=m$。$u\in S_+$ は $d_-(u)-d_+(u)=4$ を満たすので $S_-$ に 4 個以上隣接点を持つ。$S_-$ の頂点対で $S_+$ に共通隣接点を持つものを数えると $6m\le\sum_{u\in S_+}\binom{d_-(u)}2\le 2\binom m2$、よって $m\ge7$、ノルムは $2m\ge14$。

等号 $m=7$ ではすべての不等式が等号になり、$d_-(u)=4$、$d_+(u)=0$、$S_-$ の任意の 2 点は $S_+$ にちょうど 2 個の共通隣接点を持つ（したがって非隣接で、$\mu=2$ を使い切る）。$S_+$ と $S_-$ を入れ替えても同じ。外側の頂点 $z$ は $S_+$ の 2 点に同時には隣接できず、$z$ での固有方程式から $S_+$, $S_-$ への隣接数が等しい。$S_+$ から外への辺は $7\cdot10=70$ 本。∎

**補足（等号の配置は equitable 分割を強制する）.** 外側の 70 頂点を $T$、残り 15 頂点を $F$ と書く。$T$ の頂点 $w$（$S_+$ の $p$、$S_-$ の $B$ に隣接）について、$p$ 以外の 6 点・$B$ 以外の 6 ブロックとの共通隣接点（$\lambda=1$, $\mu=2$）を数えると、$w$ の外側の隣接点 12 個のうち 9 個が $T$、3 個が $F$ に入る。すると $T$–$F$ 間の辺は $70\cdot3=210=15\cdot14$ 本で、$F$ の頂点の隣接点はすべて $T$ にある。よって分割 $(S_+,S_-,T,F)$ は equitable で、商行列は

$$\begin{pmatrix}0&4&10&0\\4&0&10&0\\1&1&9&3\\0&0&14&0\end{pmatrix},\qquad\text{固有値 } 14,\ 3,\ -4,\ -4 .$$

固有値が $A$ のものと一致するので、スペクトルからも矛盾は出ない。副産物として、$F$ は 15 点の独立集合で、$T$ の各頂点を「$F$ 内の隣接点 3 個」と見ると 2-(15,3,2) デザイン（ブロック 70 個、重複なし）になる。$S_+\times S_-$ の隣接対 28 組は共通隣接点 1 個、非隣接対 21 組は 2 個を $T$ に持ち、$28+42=70$ も合う。この配置は数え上げと固有値では排除できず、排除するには探索が要る。

**Hermite 定数による挟み撃ち.** 階数 $n$ の格子は $\min\Lambda\le\gamma_n(\det\Lambda)^{1/n}$ を満たし、Blichfeldt の評価 $\gamma_n\le\tfrac2\pi\Gamma(2+\tfrac n2)^{2/n}$ から $\gamma_{44}\le 6.6471$、$\gamma_{54}\le7.8684$。$\det K=9\cdot7^a$、$\det K''=11\cdot 7^a$ を代入すると次の表になる（ノルムは偶数なので切り下げる）。

| $a$ | $\min K\le$ | $\min K''\le$ | | $a$ | $\min K\le$ | $\min K''\le$ |
|---|---|---|---|---|---|---|
| 14 | 12 | 12 | | 30 | 26 | 24 |
| 16 | 14 | 14 | | 32 | 28 | 26 |
| 18 | 14 | 14 | | 34 | 30 | 28 |
| 20 | 16 | 16 | | 36 | 34 | 30 |
| 22 | 18 | 18 | | 38 | 36 | 32 |
| 24 | 20 | 18 | | 40 | 40 | 34 |
| 26 | 22 | 20 | | 42 | 44 | 36 |
| 28 | 24 | 22 | | | | |

**系 5.**
1. $a\le14$ は定理 4 と矛盾する。定理 3 と合わせて $a\in\{16,18,\dots,42\}$。
2. $a\in\{16,18\}$ なら $\min K=14$、すなわちグラフは複葉面配置を含む。
3. $a$ の値によらず、ノルム $14$ 以上 $44$ 以下の $-4$ 整数固有ベクトルと、ノルム $36$ 以下の $3$ 整数固有ベクトルが存在する。

**線形計画上界による改良（条件付き）.** H. Cohn の表 "Table of sphere packing density bounds"（DSpace@MIT, hdl:1721.1/153311）は、次元 44 の充填密度の上界として $\Delta_{44}\le1.9018\times10^{-6}$（Cohn–Elkies の線形計画上界、Afkhami-Jeddi–Cohn–Hartman–de Laat–Tajdini, JHEP 2020 の計算）を載せている。$\gamma_n=4(\Delta_n/V_n)^{2/n}$、$V_{44}=\pi^{22}/22!$ で換算すると $\gamma_{44}\le6.3347$。現行版の表（2026-12-01 更新、`densitybounds.txt` で確認）の値 $1.8326\times10^{-6}$ なら $\gamma_{44}\le6.3241$。どちらを使っても結論は同じで、

| $a$ | 16 | 18 | 20 | 22 | 24 | 26 | 28 | 30 | 32 | 34 | 36 | 38 | 40 | 42 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| $\min K\le$ | 12 | 14 | 16 | 16 | 18 | 20 | 22 | 24 | 26 | 28 | 32 | 34 | 38 | 42 |

となる。つまり $a=16$ も消えて $a\in\{18,20,\dots,42\}$、$a=18$ なら複葉面配置が必ずあり、$-4$ 整数固有ベクトルのノルム上限は 42 になる。ただしこの線形計画上界は高精度の数値計算の結果で、区間演算などによる厳密な証明書を私は確認していない。$a=16$ を消すのに必要なのは $\gamma_{44}<6.563$（密度に直して表の値の約 2.2 倍）なので余裕は大きいが、厳密な主張としては Blichfeldt による (R4) までにとどめる。$\gamma_{54}$ の線形計画上界は調べていない。

参考: 頂点 $v$ と隣接 14 点の行は $\lambda=1,\mu=2$ から完全に決まり、その $15\times99$ ブロックだけで $\operatorname{rank}_{\mathbb F_7}N\ge14$、$\operatorname{rank}_{\mathbb F_7}M\ge15$ が出る（計算で確認）。格子の議論はこれを 2 だけ改善している。

$3$ の固有ベクトル側は、ノルム 12 の候補「二重三角柱」（$S_+$, $S_-$ がそれぞれ三角柱を誘導し、互いに辺が無い）が数え上げでは排除できないので、$\min K''$ の下界からは新しい制約が出ていない。ノルム 12 のベクトルがこの形に限ることは Lean で検証した（§18.8）。

## 6. 使い道

1. **誘導部分グラフのふるい (R6).** 階数は小行列で増えないので、$\operatorname{rank}_{\mathbb F_7}(H-3I+3J)\ge43$ か $\operatorname{rank}_{\mathbb F_7}(H-3I)\ge44$ なら $H$ は目標に含まれない。43 次の小行列式が法 7 で非零であることが証明書になる。`screen_induced_subgraph.py` が計算する。
2. **短い固有ベクトルを錨にする (R5).** 「$Ax=-4x$、$x\ne0$、$x\cdot x\le44$」を満たす整数ベクトルの存在は一般性を失わずに仮定できる。成分は $|x_u|\le 4$（§9 の不等式 $x_u^2+7|x_u|\le x\cdot x$ から。当初は $|x_u|\le6$ と書いていたが、もっと強く言える）。SAT/整数計画の場合分けや対称性の破り方に使える。
3. **梯子.** 「ノルム $2m$ 以下の $-4$ 整数固有ベクトルは存在しない」を局所的に示せるたびに $a$ の下界が上がる。Blichfeldt の表では、ノルム 14（複葉面配置）を排除できれば $a\ge20$、16 までで $a\ge22$、…、44 まで排除できれば $a>42$ となり非存在が従う。線形計画上界の表なら段が減り、14 を排除で $a\ge20$、16 までで $a\ge24$、…、42 までで非存在になる。最初の段（複葉面配置が目標に延長できるか）は有限の局所問題で、このリポジトリの SAT 基盤に合う。上の段ほど配置の種類が増えるので、最後まで登れる見込みがあるとは言えない。
4. **$a$ による場合分け.** $a$ は 14 通り。各 $a$ で $K$, $K''$ の種が決まり、$\operatorname{im}\bar N$ は次元 $a$ の自己直交符号になる。既存の GF(2)/GF(3)/素数 5 の符号解析と同じ形で扱える。

## 7. 検算の記録

`mod7_lattice_check.py`（標準ライブラリのみ、`python -I mod7_lattice_check.py --big`）。

- 既知の強正則グラフ 11 個（Petersen、$T(5),T(7),T(8),T(9),T(12),T(13)$、STS(13) のブロックグラフ、$Sp(4,3)$、$Sp(4,5)$、$Sp(4,7)$）で、$p\,\|\,r-s$、$p\nmid v(k-r)$ のとき $\operatorname{rank}_p(A-rI)=1+a_p$ が 11 個すべてで成立。$p=7$ の例は $T(9)$（$a=8$）と $Sp(4,7)$（$a=84$）。
- Milgram の公式は、判別群を全列挙できた 8 グラフ・16 格子すべてで成立。奇数の $a_p$（$T(8)$ で 7、$T(12)$ で 11）や 2 部分が非自明な場合を含む。基本可換 $p$ 部分の閉じた式は、位数 2 万以下の場合に全列挙と一致。$Sp(4,q)$ の 3 個は 2 部分が大きく全列挙できないので Milgram の確認は未実施。
- $v\le40$ の 6 グラフでは、核格子の基底から直接計算した行列式が $|E_\theta\mathbb Z^v/K_\theta|$ と一致。
- 99 の場合の恒等式（$P^2=P$、$PP''=0$、$N^2\equiv0$、$T\equiv3N$ など）を $\operatorname{span}\{I,A,J\}$ の中で厳密計算。
- 台帳が $\mathbb F_2$, $\mathbb F_3$ の階数で排除済みの 59 頂点行列 11 個（`independent_full59.json`）に (R6) を適用: $\operatorname{rank}_{\mathbb F_7}(H-3I+3J)$ は 52 または 53、$\operatorname{rank}_{\mathbb F_7}(H-3I)$ は 53 または 54 で、11 個とも法 7 でも排除される。上限との差は 10〜11 で、既存の条件（$\mathbb F_3$: 53〜54 対 45、$\mathbb F_2$: 50〜52 対 44）より余裕が大きい。

## 8. 限界と未確認事項

- 目標の存在・非存在は決まらない。$a\in\{16,\dots,42\}$ の 14 通りはどれも局所理論とは矛盾しない（§19 の大域的な議論で $a\ge30$ まで絞られた。残る 7 通りは排除できていない）。
- 補題 1・2、定理 3・定理 4、系 5 は私の導出で、人による第三者の検証は受けていない。ただしすべて Lean で検証した（§9, §16–§18）。台帳に載せる場合は、Lean のファイルを再コンパイルし、主張文が意図どおりであることを独立に読んで確認するのが適切である。
- 厳密な主張には古典的な Blichfeldt の評価だけを使った（これ自体も Lean で証明した。§18.5）。線形計画上界による改良 (R4′) は、その上界の厳密性を確認できるまで条件付きである。Lean でも仮定として扱っている（§18.6）。
- 複葉面配置が目標グラフに延長できるかどうかは、第 2 部 §12 で SAT により調べたが決着していない。
- 既知の文献（Brouwer–van Eijl の $p$-階数、強正則グラフの Smith 標準形の研究）との重複は第 1 部の時点では調べていなかった。その後の調査で、(R1)(R2) と重なる独立な結果が見つかっている（§19.9）。

---

# 第 2 部（2026-12-04 追記）: Lean による形式化と探索

## 9. Lean 4 で検証済みの部分

`lean/` 以下の 5 ファイル。Lean v4.36.0 + Mathlib v4.36.0 で、`V:\projects\Math` の既存 Lake プロジェクトから `lake env lean <ファイル>` でコンパイルする（各ファイルは単独で完結し、`import Mathlib` のみ）。5 本とも終了コード 0、`sorry` なし、`#print axioms` は `propext, Classical.choice, Quot.sound` のみ。作成は補助エージェント、コンパイルと文面の確認は私が行った。

仮定は共通で、任意の有限型 $V$ 上の整数行列 $A$ について

```lean
structure IsTarget (A : Matrix V V ℤ) : Prop where
  entries : ∀ i j, A i j = 0 ∨ A i j = 1
  symm : A.IsSymm
  diag : ∀ i, A i i = 0
  sq : A * A = (12 : ℤ) • 1 - A + (2 : ℤ) • Matrix.of (fun _ _ => (1 : ℤ))
```

| ファイル | 定理 | 内容 |
|---|---|---|
| `ShortVector.lean` | `fourteen_le_norm` | $Ax=-4x$, $x\neq0$ ならば $14\le x\cdot x$（定理 4 の不等式） |
| `ShortVector2.lean` | `even_norm` | $Ax=cx$, $c\ne14$ ならば $x\cdot x$ は偶数（$K$, $K''$ が偶格子） |
| | `twelve_le_norm_three` | $Ax=3x$, $x\ne0$ ならば $12\le x\cdot x$ |
| | `norm_eq_fourteen_structure` | $Ax=-4x$, $x\cdot x=14$ ならば成分は $0,\pm1$、$+1$ と $-1$ が 7 個ずつ、両方の台は独立集合、台の各頂点は反対側の台にちょうど 4 個の隣接点を持つ |
| `ModSeven.lean` | `N_mul_N` | $|V|=99$ のとき $N^2 = 21I-7A+959J$ |
| | `N_map_mul_N_map` | $\mathbb F_7$ 上で $\bar N^2=0$ |
| | `two_mul_rank_le` | $2\operatorname{rank}_{\mathbb F_7}\bar N\le 99$（つまり $a\le49$） |
| `Screen.lean` | `induced_rank_le` | $|V|=99$ のとき、単射 $e:\iota\to V$ で取った誘導部分グラフ $H$ について $\operatorname{rank}_{\mathbb F_7}(H-3I+3J)\le 49$（(R6) の弱い形） |
| `Outside.lean` | `outside_eq_and_le_one` | $Ax=-4x$, $x\cdot x=14$ のとき、台の外の頂点は $S_+$ と $S_-$ に同数の隣接点を持ち、その数は 1 以下 |
| | `card_outside_one` | そのうち隣接点を 1 個ずつ持つ頂点はちょうど 70 個（$T$） |
| | `card_outside_zero` | $|V|=99$ のとき、どちらにも隣接点を持たない頂点はちょうど 15 個（$F$） |

形式化の過程で定理 4 の証明は短くなった。任意の頂点 $u$ について

$$x_u^2 + 7|x_u| \le x\cdot x$$

が成り立つ（$u$ の隣接点の和が $-4x_u$、それ以外の頂点の和が $3x_u$ で、整数は $|t|\le t^2$ を満たす）。これで $|x_u|\ge2$ の成分があればノルムは 18 以上になり、§5 の場合分けは不要。残る $0,\pm1$ の場合は、$n=\mathbf 1_{S_-}$、$d=An$ として

$$12m\ \le \sum_{u\in S_+} d_u(d_u-1)\ \le\ \sum_u d_u(d_u-1) = n^{\mathsf T}A^2n - 14m = 2m^2-2m-n^{\mathsf T}An \ \le\ 2m^2-2m$$

から $m\ge7$。固有値 3 でも同じ不等式 $x_u^2+7|x_u|\le x\cdot x$ が成り立ち、$d=A\,\mathbf 1_{S_+}$ で同様に数えると $m\ge6$、すなわち $\min K''\ge12$ が出る（§5 で「候補」と書いた二重三角柱がちょうど等号の場合）。

**形式化していないもの（この 5 ファイルの範囲）.** 補題 1（判別群）、補題 2 の階数の等式、定理 3（Milgram）、Hermite 定数による評価、したがって $a$ が偶数であることや $16\le a\le42$ はこの 5 ファイルでは未検証。Mathlib には格子の判別形式や Milgram の公式が無い。その後 Tau Ceti を使って階数・偶性・Milgram の偶奇・Minkowski の下界（§16）、$\det K=9\cdot7^a$、$\det K''=11\cdot7^a$ と「$a$ は偶数、$4\le a\le44$」（§17）、さらに残り全部（§18。Blichfeldt による $a\ge16$、非分裂型、$a\le42$ を含む）を形式化した。この 5 ファイルで保証されているのは「$a\le49$」（誘導部分グラフ版を含む）と、最短ベクトルおよび等号配置の外側の個数 $(7,7,70,15)$ に関する上の表の命題だけである。(R6) の「42 以下」は (R2) に依存するので、この 5 ファイルでは 49 までしか出ていない（42 と 43 は §18.6）。§11 の行・列の構造と equitable 分割の商行列は §18.7 で形式化した。

## 10. 同じ系列のグラフでの比較

定理 4 の数え上げは srg$(v,k,1,2)$ で $t\le5$ のとき通る（$-t$ が最小固有値）。不等式と等号時の構造は Lean で検証した（§18.8）。このとき $-t$ の整数固有ベクトルのノルムは $2\bigl(1+\tfrac{t(t-1)}2\bigr)$ 以上で、等号はブロックサイズ $t$ の複葉面 2-$(1+\tfrac{t(t-1)}2,\,t,\,2)$ の接続グラフが誘導されるときに限る。

**訂正（2026-12-04）.** 当初は「一般の $t$ で通る」と書いていたが誤り。絶対値 2 以上の成分がある場合は不等式 $x_u^2+(2t-1)|x_u|\le x\cdot x$ から $x\cdot x\ge 4t+2$ を出して片付けており、これが目標の $2+t(t-1)$ 以上になるのは $t\le5$ のときだけである。成分が $0,\pm1$ の場合の数え上げはすべての $t\ge2$ で通るが、$t=11$（6273 頂点）では絶対値 2 以上の成分を持つ短いベクトルを排除できておらず、下界は $\min(2+t(t-1),\,4t+2)=46$ までしか示せていない。実際に調べた $t=2,4,5$ の不等式には影響しない。

**訂正その 2（2026-12-04、等号条件）.** $t=5$ では $4t+2=22=2+t(t-1)$ となり、上の議論だけでは「ノルムちょうど 22 で絶対値 2 の成分を持つベクトル」が排除できていなかった。したがって「等号は複葉面の接続グラフのときに限る」という主張は、$t=5$ については証明が欠けていた。これは次の議論で埋まる。$t\ge3$ なら不等式 $x_u^2+(2t-1)|x_u|\le x\cdot x$ は $x_u\ne0$ のとき等号にならない。等号なら（$x_u>0$ として）$u$ の隣接点の成分はすべて $0$ か $-1$、$u$ 以外の非隣接点の成分はすべて $0$ か $1$ で、非隣接点の成分の和 $(t-1)x_u>0$ より $x_e=1$ の非隣接点 $e$ がある。$e$ の隣接点のうち負の成分を持ち得るのは $u$ との共通隣接点 2 個だけなので $\sum_{w\sim e}x_w\ge-2$ だが、固有方程式はこれが $-t$ に等しいことを要求する。両辺の偶奇から、絶対値 2 以上の成分があれば $x\cdot x\ge4t+4$。$t=5$ では $24>22$ なので、ノルム 22 のベクトルの成分は $0,\pm1$ に限られ、下の表の結論（243 頂点のグラフでは最小ノルムが 24 以上）はそのまま成り立つ。$t=11$ の下界も 46 から 48 に上がる。

$k=t^2-t+2$ なので、既知の実現可能パラメータは $t=2$（9 頂点）、$t=4$（99 頂点）、$t=5$（243 頂点）、$t=11$（6273 頂点）に対応する。

`relatives_biplane.py` で既知の 2 グラフを全探索した（どちらも Cayley グラフなので頂点 0 を通る配置だけ調べれば足りる）。

| グラフ | $t$ | 最小ノルムの下界 | 頂点 0 を正の台に含む等号配置 |
|---|---|---|---|
| srg(9,4,1,2)（Paley 9） | 2 | 4 | 4 個。分割 (2,2,4,1) は equitable |
| srg(243,22,1,2)（Berlekamp–van Lint–Seidel） | 5 | 22 | **0 個** |

243 頂点のグラフでは、候補 14784 通りのうち点集合が独立になるのが 792 通りで、そのどれもブロック集合が 11 点にならない（33 点か 45 点になる）。つまりこのグラフの $-5$ 固有格子の最小ノルムは 24 以上で、複葉面 (11,5,2) の配置は現れない。等号配置は「この系列なら必ず現れる」ものではなく、99 の場合にどちらになるかは類推では決まらない。

## 11. 複葉面配置の内部構造（手計算）

配置が目標グラフの中にあると仮定して、$\lambda=1,\mu=2$ から強制されることを整理する。この節の数え上げは Lean で検証した（§18.7。スペクトルは多項式の恒等式の形で）。SAT の符号化（§12）はここで導いた事実だけを固定している。

**ラベル付け.** $S_+$ を Fano 平面の 7 点、$S_-$ を 7 本の直線 $L$ の補集合 $B_L$ とし、$p\sim B_L \iff p\notin L$。$T$ の 70 頂点は「$S_+$ の隣接点 $p$、$S_-$ の隣接点 $B_L$」の組 $(p,L)$ で分類でき、

- 反旗 $p\notin L$（28 組）ごとに 1 頂点 $z_{p,L}$（隣接対 $p, B_L$ のただ一つの共通隣接点）、
- 旗 $p\in L$（21 組）ごとに 2 頂点 $y^1_{p,L}, y^2_{p,L}$（非隣接対 $p,B_L$ の 2 つの共通隣接点）。

点 $p$ を持つ 10 頂点を行 $T_p$、直線 $L$ を持つ 10 頂点を列 $T^L$ と呼ぶ。

**$T$ の中の次数.** $w\in T$ が $(p,L)$ に属するとき、他の行 $T_q$ への隣接数は $q\in L$ なら 2、そうでなければ 1。他の列 $T^M$ への隣接数は $p\in M$ なら 2、そうでなければ 1。自分の行・列へは $z$ 型なら 0、$y$ 型なら 1 ずつ（$N(p)$, $N(B_L)$ が完全マッチングであることから）。合計はどちらの型でも 9 で、残り 3 が $F$ への辺。

**辺の分解.** $T$ 内の辺は 315 本で、共通隣接点の所在で 4 種類に分かれる: 同じ行の対（共通隣接点は $p$）21 本、同じ列の対 21 本、共通隣接点が $F$ にあるもの $15\cdot7=105$ 本（各 $f\in F$ の近傍は $T$ 内の 7 辺の完全マッチング）、残り 168 本は $T$ 内の三角形 56 個に分解される。

**行ごとの 3-正則グラフ.** 各 $f\in F$ は各行 $T_p$ にちょうど 2 個の隣接点を持つ（$f$ と $p$ の共通隣接点が 2 個）。そこで $T_p$ の 2 頂点を「共通の $F$-隣接点を持つとき」結ぶと、10 頂点 15 辺の 3-正則単純グラフ $G_p$ ができ、**その辺集合が $F$ と一対一に対応する**。列についても同様に $G^L$ ができる。$T_p$ の 45 対の内訳は、$y$ の相手同士 3 対（隣接）、同じ旗の $y^1,y^2$ 3 対（共通隣接点は $p$ と $B_L$）、$G_p$ の辺 15 対（共通隣接点は $p$ と $F$ の 1 点）、残り 24 対（共通隣接点は $p$ と $T$ の 1 点）。

**スペクトルの整合性.** $T\cup F$ の誘導部分グラフ $A'$ は、$U=\operatorname{span}\{\mathbf 1_F, \mathbf 1_{T_p}, \mathbf 1_{T^L}\}$（14 次元）上の作用が上の次数から完全に決まり、固有値は $\tfrac{9\pm\sqrt{249}}2$ と $-1\pm\sqrt2$（各 6 重）。$U^\perp$（71 次元）では $A'^2+A'=12$ なので固有値は $3$ と $-4$ で、トレースから重複度は $41$ と $30$ の整数になる。$\operatorname{tr}A'^2=1050$ も合い、$A$ との interlacing にも反しない。

以上のどの数え上げも矛盾を生まない。配置の可否は探索で決めるしかない。

## 12. SAT による延長探索

**問い.** 「複葉面配置を含む srg(99,14,1,2) は存在するか」。これは目標そのものより狭い問いで、どちらに決まっても情報になる。

- SAT なら、そのモデルが srg(99,14,1,2) そのものである。
- UNSAT なら $\min K\ge16$（`even_norm` と定理 4 による）。Blichfeldt の評価に入れ直すと $7^a\ge(16/6.6471)^{44}/9$、すなわち $a\ge20$ となり、(R4) が一段強くなる。目標の非存在は出ない。

**符号化（`sat/srg_sat.py`, `sat/biplane_extension.py`）.** 未確定の頂点対ごとに変数を 1 つ置き、各頂点対の共通隣接点の個数を逐次カウンタで数える（補助変数の定義は両方向とも節にしてある）。標準ライブラリだけで DIMACS を書き出し、ソルバは Lean のツールチェーンに同梱されている CaDiCaL 2.1.2 を使った。この版には時間制限のオプションが無いので、制限は呼び出し側で掛けている。ソルバが返したモデルは符号化と独立な `check_srg`（次数と全頂点対の共通隣接点数を直接数える）で検査してからでなければ「グラフ」と呼ばない。

固定したのは §11 で導いた事実だけである: $S$ 内の辺、$S$ と $T$, $F$ の間の辺、$F$ が独立集合であること、$T$ の各頂点が $T$ に 9 本・$F$ に 3 本、$F$ の各頂点が $T$ に 14 本の辺を持つこと。

**対称性の除去.** 次の 3 つを使った。どれも解を同型なものに移すだけなので、充足可能性は変わらない。

1. 各点 $p$ で、$N(p)$ の中の 6 個の $y$ 頂点は完全マッチングをなし、同じ旗の 2 頂点は結ばれない。旗の中で $y^1,y^2$ を入れ替えると、$p$ を通る 3 直線 $a<b<c$ について $a_1b_1,\ a_2c_1,\ b_2c_2$ の形にできる。
2. $F$ の 15 頂点を「最小の $T$-隣接点」の順に並べる（`full`）。
3. $F$ の頂点を行 $T_0$ への隣接対（$G_0$ の辺。相異なる）の辞書式順序で狭義に並べる（`full2`）。このとき $f_0,f_1,f_2$ は $T_0$ の先頭頂点 $y^1_{0,L_0}$ を通る $G_0$ の 3 辺で、相手は残り 7 頂点の 3 元部分集合だから、35 通りに場合分けできる（`sat/biplane_cubes.py`）。

**対照実験（`srg_sat.py` の `selftest`）.** 既知の答えと一致することを確かめた 9 件: srg(9,4,1,2), (10,3,0,1), (16,6,2,2), (15,6,1,3), (16,5,0,2) は SAT でモデルも検査を通る。存在しない (16,6,1,3), (10,3,0,2) と「Petersen グラフに三角形を固定」は UNSAT、「Paley 9 に三角形を固定」は SAT。

**不具合の記録.** 場合分け版の最初の実行は 35 件すべてが約 3 秒で「UNKNOWN」になった。原因は、辺を定数に固定したときの OR の連鎖で定数を整数として否定してしまい、CNF にリテラル 0 が混入していたこと（CaDiCaL は構文エラーで即終了していた）。定数を畳み込むように直し、ソルバのエラーは「ERROR」として時間切れと区別するようにした。`core`, `full` と対称性つきの版はこの経路を通らない（$T$–$F$ の辺がすべて変数）ので影響を受けていない。

**結果.**

| 実行 | 変数 / 節 | 制限時間 | 結果 |
|---|---|---|---|
| `core`（$S\cup T$ の 84 頂点。$T$ 内の対は上界のみ） | 667,814 / 2,348,640（辺変数 2,310） | 2400 秒 | 不明（時間切れ） |
| `full`（99 頂点、条件は等式） | 1,141,689 / 4,017,094（辺変数 3,360） | 2400 秒 | 不明 |
| `full` を設定違い 4 通りで並列（`--sat`, `--unsat`, `--shuffle`, 位相反転、種違い） | 同上 | 各 2100 秒 | 4 通りとも不明 |
| `full2` の 35 分割（24 並列） | 約 1,118,800 / 3,937,300 | 各 900 秒 | 35 件とも不明 |

**どの実行でも SAT も UNSAT も出なかった。** 配置の可否は未決着である。この規模（辺変数 3,360）は 1 台・1 時間以内の素朴な CDCL では手に負えない、というのが今回わかったことで、可否についての証拠にはならない。`core` が UNSAT なら配置は排除できたが、それも出ていない。

## 13. 自己同型を仮定した制限探索

配置を保つ自己同型があると仮定すると変数が軌道の数まで減る。$S_+$ と $S_-$ をそれぞれ保つ自己同型は Fano 平面の共線変換を引き起こす。$S$ 上で自明な自己同型にできるのは同じ旗の $y^1,y^2$ の入れ替えだけなので（$z$ 型の頂点は $(p,B_L)$ で、$F$ の頂点は $T$ 内の近傍で決まる）、その位数は 2 以下である。したがって奇素数位数の自己同型は $\mathrm{PGL}(3,2)$（位数 $168=2^3\cdot3\cdot7$）の位数 3 または 7 の元として忠実に作用する。位数 2 の場合（$S_+$ と $S_-$ を入れ替えるものを含む）は調べていない。

**位数 3（`sat/biplane_c3.py`）.** $\mathrm{PGL}(3,2)$ の位数 3 の元は互いに共役なので、$\sigma: x\mapsto 2x$ で代表できる。$\sigma$ は $S$ で点 0 と直線 $L_1$、$T$ で $z_{0,L_1}$ だけを固定する。$F$ の固定点 $f$ があれば $N(f)\subset T$ は $\sigma$ 不変な 14 点集合だが、$T$ の軌道は長さ 1 が 1 個と長さ 3 が 23 個で、$14\equiv2\pmod 3$ は作れない。**よって $F$ に固定点は無い**（手計算）。SAT でも固定点数 $b=3,6,9,12,15$ は UNSAT と出て（1.7〜54.5 秒）、この数え上げと一致した。残る $b=0$ が本体である。

**位数 7（`sat/biplane_c7.py`）.** Singer 巡回 $\tau:x\mapsto x+1$。$S$ と $T$ に固定点は無く、$F$ の固定点数は $b\in\{1,8,15\}$。$F$ の固定点が 2 個あると、その共通隣接点の集合は $\tau$ 不変で個数が 7 の倍数になり、2 にならないので、$b\in\{8,15\}$ は手計算でも不可能で、$b=1$ が本体である。Behbahani–Lam (2011) が計算機で位数 7 の自己同型を排除したと後続論文（arXiv:2608.11211 など）が引用しているので、UNSAT が期待値である（原論文は未確認）。

| 仮定 | $F$ の固定点数 $b$ | 変数 / 節（辺変数） | 結果 |
|---|---|---|---|
| 位数 3 | 0 | 397,480 / 1,399,868（1,155） | 不明（900 秒。設定違い 4 通り・各 1800 秒でも不明） |
| 位数 3 | 3, 6, 9, 12, 15 | 約 40 万 / 140 万 | UNSAT（54.5, 11.1, 2.1, 1.8, 1.7 秒）。上の数え上げと一致 |
| 位数 7 | 1 | 168,466 / 594,854（495） | **UNSAT**（426.9 秒） |
| 位数 7 | 8, 15 | 約 18 万 / 65 万 | UNSAT（36.1, 1.4 秒）。上の数え上げと一致 |

位数 7 の結果をまとめると、**複葉面配置の延長で、配置を保つ位数 7 の自己同型を持つものは無い**。これは Behbahani–Lam の（報告されている）結果の特別な場合にあたり、新しい情報ではないが、符号化とソルバの組が文献と同じ答えを出すという対照になっている。UNSAT の証明書（DRAT/LRAT）は出力・検査していないので、UNSAT はソルバの出力を信頼した主張である。

これらは制限つきの探索で、UNSAT は「その対称性を持つ延長が無い」ことしか意味しない。

## 14. 配置から決まる 28 次元部分

`biplane_invariant_lattice.py`。$W$ を「$S$ 上は任意、$T$ 上は $\alpha(p)+\beta(L)$ の形、$F$ 上は定数」のベクトル全体（28 次元）とすると、§11 の次数だけから $AW\subset W$ で、$A|_W$ は配置から完全に決まる。計算で $A^2=12I-A+2J$ が $W$ 上で成り立つことを確認した（導出の整合性の検査）。

| | 階数 | 行列式 | LLL 簡約基底のノルム | 短いベクトル |
|---|---|---|---|---|
| $K\cap W$ | 14 | $3^2\cdot5\cdot7^{19}$ | $14,\ 28^{\times9},\ 42^{\times3},\ 56$ | ノルム 20 以下は元の $x$（ノルム 14）だけ |
| $K''\cap W$ | 13 | $2^7\cdot3\cdot5\cdot7^{18}\cdot11$ | $42^{\times7},\ 56^{\times5},\ 378$ | ノルム 18 以下は無い |

もし $K\cap W$ にノルム 14 未満や奇数ノルムのベクトル、あるいは複葉面配置でないノルム 14 のベクトルがあれば、Lean で証明済みの定理と矛盾して配置が排除できた。実際にはどれも起きない。また $\bar N$ の $W$ への制限の $\mathbb F_7$-階数は 13 で、配置があるとき $a\ge13$ が出るが、これは (R4) の $a\ge16$ より弱い。**この方法では配置は排除できなかった。**

## 15. 台帳内の候補への適用と先行研究

**台帳内の候補.** (R6) のふるいを掛けられる「44 頂点以上で、隣接行列が完全に保存されていて、まだ排除されていない候補」をリポジトリ内で探したが、見つからなかった（探索は補助エージェントによる。網羅性は私自身では確認していない）。完全な行列で残っているのは、既に排除済みの 59 頂点 11 個とその派生、SRG 条件の残差が 0 でない 99 頂点の発見的探索の結果、検算用の既知グラフである。したがって (R6) で新しく排除できたものは無い。

**先行研究（2026-12-04 に検索）.**

- Thakkar–Severini, arXiv:2608.11211（2026）: 1 頂点を固定すると近傍が完全マッチングになることを使って 84 頂点の問題に簡約し、CP-SAT で符号化。未決着。$\mathbb Z_7$（固定点 1 個）のモデルは 14 コア 48 時間で不明、固定点の無い $\mathbb Z_3$ のモデルは 1800 秒で不明と報告されている。
- Cesarz–Woldar, arXiv:2308.02978（Algebraic Combinatorics 2025）: 自己同型群 $G$ について、$7\mid |G|$ なら $G\cong\mathbb Z_7$、$2\mid|G|$ なら $|G|\mid 6$。
- どちらにも、法 7 の階数、固有格子・判別群、$-4$ 固有ベクトルの最小ノルム、複葉面の部分構造は現れない（補助エージェントによる本文の確認。私自身は全文を読んでいない）。重複が無いことの証明にはならない。

**外部の Lean 資産（2026-12-04 に確認）.** [open-goat/pequalnp-proofs](https://github.com/open-goat/pequalnp-proofs)（計算量理論の Lean 4 証明集、Apache-2.0、Lean v4.36.0）を GitHub の API とコード検索で調べた。強正則グラフ・隣接行列のスペクトル・格子・二次形式に当たる内容は見つからなかった（`IsSRGWith`、`adjMatrix`、`legendreSym`、`ZLattice` などの検索は 0 件。ただし 7 万ファイル超のうち読んだのはごく一部）。使える可能性があるのは `lean/PEqualNP/Library/LRAT/Checker.lean`（578 行、import なし）で、LRAT 形式の UNSAT 証明書（RUP ステップ）を Lean の核の中で検査し、`check_sound : check F fk toks = true → ¬ FormulaSat F` によって標準の 3 公理だけの定理にする。分割検査（`checkFirst_sound`、`checkSeg_sound`、`checkLast_sound`）もある。§12–§13 の UNSAT の結果を Lean の定理にする道具になり得るが、そのためには (i) RUP だけの LRAT 証明書をソルバーに出させること、(ii) CNF の符号化が元の命題を表すことを Lean で証明すること、(iii) 証明書が核で検査できる大きさであること（同リポジトリの証明書は 1 ファイル 45 万字程度に分割されている）が必要で、どれも未着手である。(iii) は現状の符号化では厳しい見込み: この検査器は節を「リテラル番号をビット位置とするビットマスク」1 個の自然数で持つので（ファイル冒頭の説明による私の読み）、変数が 17 万〜40 万、節が 60 万〜140 万ある §13 の CNF ではマスクだけで数十 GB になる。逐次カウンタの補助変数を減らした符号化に作り直す必要がある。未決着の問い（複葉面配置の延長）はそもそも UNSAT が得られていないので、これで決まるわけではない。ほかに Fano 平面のデータ定義 `fanoLines`（$\{0,1,3\}+w \bmod 7$）があるが、定義だけである。

本ノートの簡約はこれらと性質が違う。1 頂点の近傍はどの目標グラフにもあるが、複葉面配置は**あるとは限らない**。配置が強制されるのは $a=18$ の場合だけで、それも数値的な線形計画上界を認めたときに限る（§5）。

## 16. Tau Ceti を使った固有格子の形式化

§9 の時点では「Mathlib に判別形式も Milgram の公式も無い」ために格子論の部分が未形式化だった。Mathlib の下流ライブラリ Tau Ceti（[TauCetiProject/TauCeti](https://github.com/TauCetiProject/TauCeti)）には整数格子・判別形式・Milgram の公式・Minkowski の定理があるので、それを使って $K$, $K''$ を格子として定式化し直した。

**環境.** Lean v4.37.0-rc1、Tau Ceti rev `1fb0789b`（`C:\projects\riemann-hypothesis\.lake\packages\TauCeti` のローカルコピー）。`lean/build_tauceti.sh` が §9 の 5 ファイルと下の 7 ファイルを依存順にコンパイルする（`.olean/` に出力。必要な Tau Ceti モジュールは同スクリプトの冒頭に書いた `lake build` でソースからビルド済み）。全 12 ファイルが終了コード 0、`sorry` なし、表示させた `#print axioms` はすべて `propext, Classical.choice, Quot.sound`。`#print axioms` は依存先を辿るので、使っている Tau Ceti 側の定理にも `sorry` や追加公理が無いことを含む。`TcDefs`・`TcBridge`・`TcMain` は私、残り 4 本は補助エージェントが書き、私が再コンパイルして主張文を読んだ。

| ファイル | 行数 | 内容 |
|---|---|---|
| `TcDefs.lean` | 92 | `eigenModule A c`（$Ax=cx$ の整数解の $\mathbb Z$-加群）、`eigenLattice A c : TauCeti.IntegralLattice (ℚ ⊗[ℤ] eigenModule A c)`、`eigenEquiv`、`integralForm_eigenEquiv`（格子の形式は内積 $x\cdot y$ そのもの） |
| `TcBridge.lean` | 156 | `G.IsSRGWith 99 14 1 2` と §9 の `IsTarget` の同値（`adjMatrix_facts`、`exists_graph_of_isTarget`）。§9 の定理のグラフ版 |
| `TcRank.lean` | 303 | `finrank_eigenModule_neg_four`（階数 44）、`finrank_eigenModule_three`（階数 54） |
| `TcEigenLattice.lean` | 220 | 正定値、偶、`fourteen_le_minimum`、`twelve_le_minimum_three`、`gaussSign_eigenLattice`（Milgram）、`determinant_neg_four_lower_bound_sharp`（Minkowski） |
| `TcExponent.lean` | 293 | 判別群の指数: `sixtythree_smul_discriminantGroup_neg_four`、`seventyseven_smul_discriminantGroup_three`、`discriminant_neg_four_dvd`、`discriminant_three_dvd` |
| `TcGaussSignOdd.lean` | 197 | 奇数位数の非退化有限二次加群の Gauss 符号の法 4 での値（下記） |
| `TcMain.lean` | 158 | 統合定理 |

**主定理**（`TcMain.lean`。`G : SimpleGraph V`、`K := eigenLattice (G.adjMatrix ℤ) (-4)`、`K'' := eigenLattice (G.adjMatrix ℤ) 3`）。

```lean
theorem eigenLattice_neg_four (h : G.IsSRGWith 99 14 1 2) :
    K.IsPosDef ∧ K.IsEven ∧ Module.finrank ℤ K = 44 ∧ 14 ≤ K.minimum ∧
    (5153 : ℤ) ≤ K.determinant ∧
    ∃ i j : ℕ, K.determinant = 3 ^ i * 7 ^ j ∧ Even (i + j)

theorem eigenLattice_three (h : G.IsSRGWith 99 14 1 2) :
    K''.IsPosDef ∧ K''.IsEven ∧ Module.finrank ℤ K'' = 54 ∧ 12 ≤ K''.minimum ∧
    ∃ j l : ℕ, K''.determinant = 7 ^ j * 11 ^ l ∧ Odd (j + l)
```

（実際のファイルでは `K`, `K''` を展開して書いてある。）

**証明の組み立て.**

1. *階数.* 整数行列 $Q_1 = 27I-9A+J$ は像が $-4$ 固有空間に入り、その上で $63$ 倍に働く。したがって $Q_1/63$ は $\mathbb Q$ 上の射影で、次元は $\operatorname{tr}Q_1/63 = (27\cdot99+99)/63 = 44$。$3$ の側は $Q_2=11(A+4I)-2J$ で $\operatorname{tr}Q_2/77 = (44\cdot99-2\cdot99)/77=54$。整数固有加群の階数は局所化（`IsLocalizedModule`）で有理固有空間の次元に等しい。
2. *判別群の指数.* 同じ $Q_1$ は $(A+4I)Q_1=0$ で、$K$ 上では $63$ 倍。双対格子の元 $y$ に対し $63y$ は「$Q_1$ の列との内積」として整数ベクトルに書けるので $63K^\ast\subseteq K$。$K''$ には $Q_2=11(A+4I)-2J$（$K''$ 上で 77 倍）を使う。Tau Ceti の `natCard_discriminantGroup_dvd_pow_finrank` と合わせて $\det K \mid 63^{44}$、$\det K''\mid 77^{54}$。
3. *Milgram.* `gaussSign_discriminantQuadraticModule_eq_sigPos_sub_sigNeg` と正定値性から、判別形式の Gauss 符号は階数 mod 8、つまり $K$ で $4$、$K''$ で $6$。
4. *法 4 への還元*（`gaussSign_cast_four_of_odd`）。奇数位数の非退化有限二次加群 $D$ は奇素数冪の巡回形式の直交和に分解でき（`exists_isometry_pi_oddCyclic`）、各成分の符号は `gaussSign_oddCyclic` で与えられる。法 4 では二次剰余記号の寄与が消えて
$$\operatorname{gaussSign}(D) \equiv 2\sum_{p\equiv 3\ (4)} v_p(\#D) \pmod 4 .$$
$3, 7, 11$ はどれも $\equiv3\pmod4$ なので、$\det K=3^i7^j$ で符号 4 なら $i+j$ は偶数、$\det K''=7^j11^l$ で符号 6 なら $j+l$ は奇数。
5. *Minkowski.* `IsPosDef.minimum_pow_mul_pi_pow_le` に $n=44$、$\min\ge14$ を入れると $(14\pi)^{44}\le 4^{44}(22!)^2\det K$、すなわち $\det K\ge5153$。

**ノートの主張との対応.**

- 補題 1・2 を認めて $\det K=9\cdot7^a$、$\det K''=11\cdot7^a$ とすると、二つの偶奇の主張はどちらも「$a$ は偶数」になる。つまり (R2) の前半は「補題 1・2 ＋ Lean で検証済みの定理」に帰着した。Lean だけで言えているのは上の主定理の形までで、3 の冪がちょうど $3^2$ であること、7 の冪の指数が $\operatorname{rank}_{\mathbb F_7}(A-3I+3J)$ に等しいことはこの節では未形式化（§17 で形式化した）。
- $\det K\ge5153$ は、補題 1 と合わせても $9\cdot7^a\ge5153$ すなわち $a\ge4$ しか与えない。(R4) の $a\ge16$ は Blichfeldt の評価によるもので、Tau Ceti にあるのは Minkowski の評価までなので、この節の時点では Lean で届いていなかった（§18.5 で Blichfeldt の評価を証明した）。
- Gauss 符号の法 8 の情報（(R2) の「非分裂型」）はこの節では使っていない。法 4 に落として偶奇だけを取り出した。法 8 の情報は §18.4 で使った。
- `eigenLattice` は `TauCeti.IntegralLattice.ofIntegralForm` で作った抽象的な格子だが、`eigenEquiv` と `integralForm_eigenEquiv` によって「台は $Ax=cx$ の整数解全体、形式は通常の内積」であることが Lean の中で固定されている。`determinant`・`minimum`・`discriminantQuadraticModule` の意味は Tau Ceti の定義に従う。

**この節の時点で未形式化だったもの.** 補題 1（判別群の位数）と補題 2（7-階数との等式）は §17 で、(R2) の非分裂型、(R4)(R5) の Blichfeldt による評価、(R6) の上限 42、§11 の配置の内部構造は §18 で形式化した。

## 17. 補題 1・2 の形式化: $\det K = 9\cdot 7^a$

§16 に 4 ファイルを追加し、判別群の位数を $a=\operatorname{rank}_{\mathbb F_7}(A-3I+3J)$ で表す等式を Lean で証明した。`build_tauceti.sh` は全 16 ファイルを依存順にコンパイルする。`.olean` を消してからの再ビルドで終了コード 0、エラー・警告なし、`sorry` なし、表示させた `#print axioms` 51 件はすべて `propext, Classical.choice, Quot.sound`。`TcDivSubgroup`・`TcDet` は私、`TcDual`・`TcIndex` は補助エージェントが書き、私が再コンパイルして主張文を読んだ。

| ファイル | 行数 | 内容 |
|---|---|---|
| `TcDivSubgroup.lean` | 48 | `divSubgroup Q n`: $Qv\in n\mathbb Z^V$ となる整数ベクトル $v$ のなす部分群 |
| `TcDual.lean` | 282 | `exists_dotProduct_eq_of_saturated`（飽和部分加群上の整数値線形形式は $\mathbb Z^V$ のベクトルとの内積で書ける）、`discriminant_eq_index`（判別式 $=$ `divSubgroup Q N` の指数） |
| `TcIndex.lean` | 279 | `index_divSubgroup_Q₁`（指数 $9\cdot7^a$）、`index_divSubgroup_Q₂`（指数 $11\cdot7^a$）。$A$ への仮定は不要 |
| `TcDet.lean` | 162 | 統合定理 |

**主定理**（`TcDet.lean`）。`rankSeven A` は $(A-3I+3J)$ を `ZMod 7` に写した行列の `Matrix.rank`。

```lean
theorem determinant_eigenLattices (h : G.IsSRGWith 99 14 1 2) :
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    (eigenLattice (G.adjMatrix ℤ) 3).determinant = 11 * 7 ^ rankSeven (G.adjMatrix ℤ) ∧
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    4 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 44
```

**証明の組み立て.** §2–§3 の局所化による議論ではなく、次の直接的な数え上げにした。

1. *$K$ は $\mathbb Z^V$ の直和因子.* $dv\in K$、$d\ne0$ なら $v\in K$ なので $\mathbb Z^V/K$ は有限生成でねじれが無く、自由、したがって商写像は分裂する。これで $K$ 上の整数値線形形式はすべて $m\mapsto v\cdot m$（$v\in\mathbb Z^V$）の形になる。ここが「$\mathbb Z^{99}$ がユニモジュラーで $K$ が原始的だから $K^*=P\mathbb Z^{99}$」（§1）の中身である。
2. *判別群.* $Q$ が対称で、列が $K$ に入り、$K$ 上で $N\ne0$ 倍に働くとき、$v\mapsto [\,N^{-1}Qv\,]$ は $\mathbb Z^V\to K^*/K$ の全射（1 による）で、核は $\{v : Qv\in N\mathbb Z^V\}$。よって $\det K = [\mathbb Z^V : \{v: Qv\in N\mathbb Z^V\}]$。
3. *指数.* $Q_1=27I-9A+J$、$N=63$ では、条件は「9 で割れる」かつ「7 で割れる」に分かれる。前者は $(Q_1v)_i\equiv\sum_jv_j\pmod 9$ なので $9\mid\sum v$、指数 9。後者は $\bar Q_1\bar v=0$ で、指数は像の位数 $7^{\operatorname{rank}\bar Q_1}$。$Q_1+2N_A = 21I-7A+7J$（$N_A:=A-3I+3J$）より $\bar Q_1=-2\bar N_A$ で階数は $a$。指数が互いに素な部分群の共通部分の指数は積なので $9\cdot7^a$。$Q_2=11(A+4I)-2J$、$N=77$ でも同様で、$(Q_2v)_i\equiv-2\sum v\pmod{11}$、$\bar Q_2=4\bar N_A$ から $11\cdot7^a$。
4. *$a$ の偶奇と範囲.* §16 の Milgram の偶奇に $\det K=3^2\cdot7^a$ を入れると $2+a$ が偶数。$K''$ 側からも $a+1$ が奇数として同じ結論が出る（`even_rankSeven'`）。$\det K\ge5153$ から $a\ge4$、$\det K\mid 63^{44}$ から $a\le44$。

**ノートの主張との対応.**

- (R1) は Lean で検証済みになった。二つの格子で**同じ** $a$ が現れること（§2 の証明では指数 $m=11$ の議論で示した部分）は、どちらの 7 部分も同じ行列 $\bar N_A$ の階数として出るので、別の議論なしに従う。
- (R2) のうち「$a$ は偶数」は Lean で検証済み。範囲は Lean では $4\le a\le44$ で、ノートの $2\le a\le42$ と比べると下側は Minkowski の分だけ強く、上側は $a\ne44$（定理 3-3、法 8 の情報が要る）が無い分だけ弱い。§18 で $16\le a\le42$ にした。
- (R6) の誘導部分グラフ版は、この節の時点では上限 49（`Screen.lean`）のままだった。§18.6 で 42 と 43 にした。
- 補題 1 の群構造 $\mathbb Z/9\oplus(\mathbb Z/7)^a$ のうち、Lean にあるのは位数 $9\cdot7^a$ と「63 倍で消える」こと。7 部分が $(\mathbb Z/7)^a$ であることはこの二つから従うが、3 部分が巡回群 $\mathbb Z/9$ であること（$(\mathbb Z/3)^2$ でないこと）はこの節では定理にしていなかった（§18.2 で群の同型として証明した）。
- 補題 2 の 1（$\operatorname{rank}_{\mathbb F_7}(A-3I)=a+1$）と 3（$\operatorname{im}\bar N=\bar K\cap\bar K''$）はこの節では未形式化だった（§18.3 で形式化した）。$\bar N^2=0$ は §9 の `N_map_mul_N_map` にある。

**この節の時点で未形式化だったもの.** 定理 3-2, 3-3（非分裂型、$a\ne44$）、(R4)(R5) の Blichfeldt による評価（$16\le a$、短いベクトルの存在）、(R6) の上限の差し替え、§11 の配置の内部構造は §18 で形式化した。(R4′) の線形計画上界そのものは未形式化のまま（§18.10）。

## 18. 残りの形式化: 群構造、補題 2、非分裂型と $a\ne44$、Blichfeldt、配置の構造

第 1 部の主張のうち §17 までに Lean に入っていなかったものを形式化した。結果として (R1)〜(R6) はすべて Lean で検証済みになり、(R4′) は「$\gamma_{44}\le6.335$ を仮定すれば」という条件付きの定理として入った。何が残ったかは §18.10 にまとめる。

### 18.1 統合定理

`TcBounds.lean`。`G : SimpleGraph V`、`A := G.adjMatrix ℤ`、`K := eigenLattice A (-4)`、`K'' := eigenLattice A 3` と略記する（ファイルでは展開してある）。

```lean
theorem rankSeven_and_minima (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven A) ∧ 16 ≤ rankSeven A ∧ rankSeven A ≤ 42 ∧
    K.determinant = 9 * 7 ^ rankSeven A ∧ K''.determinant = 11 * 7 ^ rankSeven A ∧
    14 ≤ K.minimum ∧ K.minimum ≤ 44 ∧ 12 ≤ K''.minimum ∧ K''.minimum ≤ 36
```

つまり $a\in\{16,18,\dots,42\}$、$\det K=9\cdot7^a$、$\det K''=11\cdot7^a$、$14\le\min K\le44$、$12\le\min K''\le36$。

### 18.2 補題 1 の群構造（`TcGroup.lean`）

```lean
theorem nonempty_discriminantGroup_neg_four_addEquiv (hA : Conway99.IsTarget A)
    (hcard : Fintype.card V = 99) :
    Nonempty ((eigenLattice A (-4)).DiscriminantGroup ≃+ ZMod 9 × (Fin (rankSeven A) → ZMod 7))
theorem nonempty_discriminantGroup_three_addEquiv ... :
    Nonempty ((eigenLattice A 3).DiscriminantGroup ≃+ ZMod 11 × (Fin (rankSeven A) → ZMod 7))
```

§17 の証明 2, 3 で、判別群は $\mathbb Z^V$ を $\{v : 9\mid\sum v\}\cap\{v:\bar Q_1\bar v=0\}$ で割ったものだった。これは準同型 $v\mapsto(\sum v \bmod 9,\ \bar Q_1\bar v)$ の核で、像は位数の比較から $\mathbb Z/9\times\operatorname{im}\bar Q_1$ 全体になる。$\operatorname{im}\bar Q_1$ は $a$ 次元の $\mathbb F_7$-空間。これで 3 部分が巡回群 $\mathbb Z/9$ であること（$(\mathbb Z/3)^2$ でないこと）も定理になった。

### 18.3 補題 2（`TcModSevenKernel.lean`）

$\bar K$, $\bar K''$ を `eigenRed A (-4)`, `eigenRed A 3`（整数固有ベクトルの法 7 還元全体）、$\bar M$, $\bar N$ を `Mbar A`, `Nbar A` とする。

| 定理 | 内容 |
|---|---|
| `finrank_redSubmodule` | $\mathbb Z^V$ の飽和部分加群の法 7 還元の次元は元の階数に等しい |
| `finrank_eigenRed_neg_four`, `finrank_eigenRed_three` | $\dim\bar K=44$、$\dim\bar K''=54$ |
| `rank_Mbar` | $\operatorname{rank}_{\mathbb F_7}(A-3I)=a+1$（補題 2-1） |
| `ker_Mbar` | $\ker\bar M=\bar K+\bar K''$（補題 2-1） |
| `ker_Nbar` | $\ker\bar N=\bar K+\bar K''+\mathbb F_7\mathbf 1$（補題 2-2） |
| `range_Nbar`, `finrank_eigenRed_inf` | $\operatorname{im}\bar N=\bar K\cap\bar K''$、次元 $a$（補題 2-3） |
| `dotProduct_eq_zero_of_mem_range_Nbar` | $\operatorname{im}\bar N$ は自己直交 |

証明は §3 の指数の議論を使わず、$\operatorname{im}\bar N=\bar K\cap\bar K''$ を先に示す形にした。$\subseteq$ は $\bar N\bar x=3\,\overline{Q_1x}=2\,\overline{Q_2x}$（$Q_1\equiv-2N$、$Q_2\equiv4N$）と $Q_1x\in K$、$Q_2x\in K''$ から。$\supseteq$ は、$m\in K$、$m'\in K''$、$m-m'=7z$ のとき $Q_1$ を掛けると $Q_1m'=0$、$Q_1m=63m$ なので $Q_1z=9m$、よって $\bar m=4\cdot\overline{Q_1z}=-\bar N\bar z$。これで $\dim(\bar K\cap\bar K'')=a$、$\dim(\bar K+\bar K'')=98-a$ が出て、核の等式は包含と次元の比較で決まる。

**§3 の補足（Smith 標準形の 7 部分、`TcSmith.lean`）.** Mathlib の `Module.Basis.SmithNormalForm`（$\mathbb Z^V$ の基底 $b$ と、像 $(A+4I)\mathbb Z^V$ の基底 $a_ib_{f(i)}$ の組）で述べた。

```lean
theorem smithNormalForm_add_four (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    {ι : Type*} {n : ℕ}
    (snf : Module.Basis.SmithNormalForm
      (LinearMap.range (A + (4 : ℤ) • (1 : Matrix V V ℤ)).mulVecLin) ι n) :
    n = 55 ∧ (∀ i, snf.a i ∣ 126) ∧
    (Finset.univ.filter fun i => ¬ (7 : ℤ) ∣ snf.a i).card = rankSeven A + 1 ∧
    (Finset.univ.filter fun i => (7 : ℤ) ∣ snf.a i).card + rankSeven A = 54
```

対角成分は 55 個（残り 44 個が 0 に当たる）、どれも $126$ の約数なので 49 では割れず（`not_fortynine_dvd`）、7 と素なものが $a+1$ 個、7 で割れるものが $54-a$ 個。このような対角形が存在することも示してある（`nonempty_smithNormalForm_add_four`）。証明は §3 の「非零不変因子の積」ではなく、恒等式 $(A+4I)(21I-A)=126I-2Q_1$ を使った。$Q_1w=0$（$w\perp K$）なら $126w\in(A+4I)\mathbb Z^V$（`smul_mem_range_of_Q₁_mulVec_eq_zero`）で、$b_{f(i)}$ にこれを使うと $a_i\mid126$。7 と素な成分の個数は像の法 7 還元の次元、つまり $\operatorname{rank}\bar M=a+1$ である。Mathlib のこの構造は $a_i\mid a_{i+1}$ を要求しないので、主張は任意の対角形について成り立つ。§3 に書いた「非零不変因子の積が $2\cdot7^{54-a}$」という等式そのものは形式化していない（7 部分についての結論は上の定理に含まれる。2 部分と 3 部分は $a_i\mid126$ までしか言っていない）。

### 18.4 定理 3-2, 3-3: 非分裂型と $a\ne44$（`TcNonSplit1–3.lean`）

`gramN A x` を整数ベクトルの族 $x_1,\dots,x_n$ の、形式 $N=A-3I+3J$ に関する Gram 行列 $(x_i^{\mathsf T}Nx_j)$ とする。

```lean
theorem legendreSym_det_gramN (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (x : Fin (rankSeven A) → V → ℤ) (hdet : ¬ (7 : ℤ) ∣ (gramN A x).det) :
    legendreSym 7 (gramN A x).det = -(-1) ^ (rankSeven A / 2)
theorem exists_not_dvd_det_gramN (hA) (hcard) :
    ∃ x : Fin (rankSeven A) → V → ℤ, ¬ (7 : ℤ) ∣ (gramN A x).det
theorem rankSeven_ne_fortyfour (hA) (hcard) : rankSeven A ≠ 44
```

一つ目が定理 3-2 である。$\bar N$ が $\mathbb F_7^{V}/\ker\bar N$（$a$ 次元）に誘導する非退化形式の判別式は、基底の取り方によらず平方類 $-(-1)^{a/2}$ に入る。二つ目は条件を満たす $x$ が実際にあること（主張が空でないこと）。§4 の $T\equiv3N$ はこの証明の中に現れる（`discriminantPairing_psi_nine_nsmul`）ので、$T$ の代わりに $N$ で述べても平方類は変わらない（$3^a$ は $a$ が偶数なので平方）。

*証明の組み立て.*

1. （`TcNonSplit1.lean`、格子もグラフも現れない部分）位数 $9\cdot7^a$、63 倍で消え 21 倍では消えない非退化有限二次加群 $D$ で、Gauss 符号が $4\in\mathbb Z/8$、$a$ が偶数のものを考える。Tau Ceti の分解定理 `exists_isometry_pi_oddCyclic` で $D$ を奇素数冪の巡回形式の直交和に分け、`gaussSign_pi` と `gaussSign_oddCyclic` で符号を足し上げる。3 部分は $\mathbb Z/9$ 一個で寄与 0、7 部分は $\mathbb Z/7$ が $a$ 個で、$k$ 番目の寄与は $-6+2(1-(\tfrac{\theta_k}7))$。合計が 4 であることから $\prod_k(\tfrac{t_k}7)=-(-1)^{a/2}$（$t_k$ は対角化した 7 部分の対角成分の分子。`exists_sevenFrame`）。7 倍で消える元の族の Gram 行列の行列式は、7 で割れなければこの積と同じ Legendre 記号を持つ（`legendreSym_det_of_sevenFrame`）。
2. （`TcNonSplit2.lean`）$K$ の判別形式は 1 の仮定を満たす（位数は §17、Gauss 符号は Milgram で階数 $44\equiv4$）。§17 の全射 $\Psi:v\mapsto[Q_1v/63]$ について $b(\Psi v,\Psi w)=v^{\mathsf T}Q_1w/63$ で、$\Psi(9x_i)$ は 7 倍で消える。$Q_1\equiv-2N\pmod 7$ なので、その Gram 行列は $\tfrac17\cdot 9\cdot(-2)\,\mathrm{gramN}=\tfrac17\cdot3\,\mathrm{gramN}$ と法 1 で一致する。$3^a$ は平方なので Legendre 記号は $\det\mathrm{gramN}$ のものと同じ。
3. （`TcNonSplit3.lean`）$a=44$ と仮定する。$K$ の $\mathbb Z$-基底 $k_1,\dots,k_{44}$ と、$x_i\cdot k_j=\delta_{ij}$ となる整数ベクトル $x_i$ を取る（$K$ は直和因子）。$X=(x_i^{\mathsf T}Q_1x_j)$、$G_K=(k_i\cdot k_j)$ とすると $X^{\mathsf T}G_K=63I$ で、$\det X=63^{44}/(9\cdot7^{44})=9^{43}$。法 7 で非零の平方なので、$Q_1\equiv-2N$（$(-2)^{44}$ は平方）より $\det\mathrm{gramN}$ も非零の平方、Legendre 記号は $+1$。一方 2 から $-(-1)^{22}=-1$。矛盾。

§4 の証明（$a=44$ なら 7 進で $K=7K^*$、$\det T=1/9$）と同じ内容を、局所化を使わずに書いたものである。

**Witt 指数（`TcWitt.lean`）.** 定理 3-2 の括弧書き「Witt 指数 $a/2-1$」のうち、グラフに関する情報を持つのは上界の側（$a/2$ 次元の全等方部分空間が無いこと）である。

```lean
theorem two_mul_finrank_map_Nbar_lt (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99)
    (W : Submodule (ZMod 7) (V → ZMod 7))
    (hW : ∀ u ∈ W, ∀ w ∈ W, u ⬝ᵥ (Nbar A *ᵥ w) = 0) :
    2 * Module.finrank (ZMod 7) (W.map (Nbar A).mulVecLin) < rankSeven A
```

$W\subset\mathbb F_7^V$ が形式 $\bar N$ について全等方なら、$\mathbb F_7^V/\ker\bar N$ での像（$\bar NW$ と同じ次元）は $a/2$ 次元未満である。証明: 像が $m=a/2$ 次元あれば、$w_1,\dots,w_m\in W$ と $w_i^{\mathsf T}\bar Nu_j=\delta_{ij}$ となる $u_j$ が取れ、$u_j$ を取り直して $w_i\pm u_i$ を並べると Gram 行列は $\operatorname{diag}(2,\dots,2,-2,\dots,-2)$、行列式 $(-4)^m$ で Legendre 記号は $(-1)^m$。これは `legendreSym_det_gramN` の $-(-1)^{a/2}$ に反する。整数ベクトルで述べた版が `not_exists_isotropic_gramN`。下界の側（$a/2-1$ 次元の全等方部分空間が存在すること）は、偶数次元の非退化二次形式なら分裂・非分裂によらず成り立つ一般論で、グラフについての情報を含まないので形式化していない。

### 18.5 Blichfeldt の評価（`Blichfeldt.lean`、`TcBlichfeldt.lean`）

Mathlib にも Tau Ceti にも Blichfeldt の評価は無かったので、一般の定理として証明した。`Blichfeldt.lean` は Mathlib だけに依存する。

```lean
theorem two_div_mul_volume_ball_le_covolume (L : Submodule ℤ E) [DiscreteTopology L]
    [IsZLattice ℝ L] {r : ℝ} (hr : 0 < r) (hmin : ∀ x ∈ L, x ≠ 0 → 2 * r ≤ ‖x‖) :
    2 / (Module.finrank ℝ E + 2) * (volume (Metric.ball (0 : E) (√2 * r))).toReal
      ≤ ZLattice.covolume L

theorem TauCeti.IntegralLattice.IsPosDef.minimum_pow_mul_pi_pow_le_blichfeldt (hL : L.IsPosDef) :
    (L.minimum : ℝ) ^ finrank ℤ L * Real.pi ^ finrank ℤ L
      ≤ 2 ^ finrank ℤ L * Real.Gamma (finrank ℤ L / 2 + 2) ^ 2 * L.determinant
```

二つ目は $\gamma_n\le\tfrac2\pi\Gamma(2+\tfrac n2)^{2/n}$ を $n$ 乗して分母を払った形で、§5 で使った評価そのものである。

*証明.* $R=\sqrt2\,r$、$f(x)=\max(0,\,1-\|x\|^2/R^2)$ とする。互いの距離が $2r$ 以上の点 $u_1,\dots,u_k$ について $k(k-1)\cdot4r^2\le\sum_{i,j}\|u_i-u_j\|^2\le2k\sum_i\|u_i\|^2$ なので $\sum_i(1-\|u_i\|^2/R^2)\le1$。したがって任意の $x$ で $\sum_{\lambda\in\Lambda}f(\lambda+x)\le1$。基本領域 $D$ 上で積分して $\int f=\int_D\sum_\lambda f(\lambda+x)\,dx\le\operatorname{covol}\Lambda$。左辺は層に分けて $\int_0^1\operatorname{vol}B(\sqrt{1-t}\,R)\,dt=\tfrac{2}{n+2}\operatorname{vol}B(R)$。整数格子への移行は Tau Ceti の Euclid 空間への実現（`PosDef/Covolume.lean`）を使い、Minkowski 版 `minimum_pow_mul_pi_pow_le` と同じ手順で行った。

固有格子に入れると $(\min K)^{44}\pi^{44}\le2^{44}(23!)^2\det K$、$(\min K'')^{54}\pi^{54}\le2^{54}(28!)^2\det K''$（`blichfeldt_neg_four`, `blichfeldt_three`）。$\min K\ge14$ から $\det K\ge171363886086281$（`determinant_neg_four_lower_bound_blichfeldt`。Minkowski では 5153 だった）、$\min K''\ge12$ から $\det K''\ge7906403992$。

### 18.6 (R4)(R5)(R6)、§5 の表、梯子（`TcBounds.lean`）

$\pi>3.141592$（Mathlib の `Real.pi_gt_d6`）を使って Blichfeldt の不等式を自然数の不等式に直し、核による計算（`decide +kernel`）で判定している。追加の公理は入らない。

| 定理 | 内容 | ノートでの位置 |
|---|---|---|
| `rankSeven_le_fortytwo` | $a\le42$（$a$ は偶数で $\le44$、$\ne44$） | (R2) |
| `sixteen_le_rankSeven` | $a\ge16$ | (R4)、系 5-1 |
| `minimum_neg_four_le_table`, `minimum_three_le_table` | §5 の表の 14 行（$a=16,\dots,42$）すべて。行 $(a_0,b,b'')$ について $a\le a_0$ ならば $\min K\le b$、$\min K''\le b''$ | §5 の表 |
| `exists_norm_fourteen_of_rankSeven_le` | $a\le18$ ならノルム 14 の $-4$ 整数固有ベクトルがある | 系 5-2 |
| `exists_eigenvector_neg_four` | $Ax=-4x$、$x\ne0$、$14\le x\cdot x\le44$ となる整数ベクトル $x$ がある | (R5)、系 5-3 |
| `exists_eigenvector_three` | $Ax=3x$、$x\ne0$、$12\le x\cdot x\le36$ となる整数ベクトル $x$ がある | (R5)、系 5-3 |
| `abs_le_four_of_norm_le` | $Ax=-4x$、$x\cdot x\le44$ なら $|x_u|\le4$ | §6-2 |
| `ladder_neg_four` | 表の行 $(a_0,b,\cdot)$ について、$\min K>b$ なら $a\ge a_0+2$ | §6-3 |
| `false_of_fortyfour_lt_minimum` | $\min K>44$ は不可能（梯子の最上段） | §6-3 |
| `induced_rank_N_le`, `induced_rank_M_le` | 単射 $e:\iota\to V$ による誘導部分グラフ $H$ について $\operatorname{rank}_{\mathbb F_7}(H-3I+3J)\le42$、$\operatorname{rank}_{\mathbb F_7}(H-3I)\le43$ | (R6)、§6-1 |

§5 の表の $a=14$ の行（$\min K\le12$）は `sixteen_le_rankSeven` の証明の中で $a\le15$ の形で使っている。§6-2 には「成分は $|x_u|\le6$」と書いていたが、§9 の不等式 $x_u^2+7|x_u|\le x\cdot x$ から $|x_u|\le4$ まで言える（$5^2+35>44$）。§6 を直した。

**(R4′)、条件付き.** 線形計画上界は証明していない。仮定

$$\texttt{hγ}:\quad (\min K)^{44}\le 6.335^{44}\cdot\det K$$

を置いたうえで、次を証明した。

| 定理 | 内容 |
|---|---|
| `eighteen_le_rankSeven_of_hermite` | `hγ` のもとで $a\ge18$ |
| `minimum_neg_four_le_fortytwo_of_hermite` | `hγ` のもとで $\min K\le42$ |
| `minimum_neg_four_le_lpTable` | `hγ` のもとで §5 の二つ目の表の 14 行すべて |
| `ladder_neg_four_of_hermite` | `hγ` のもとでの梯子 |

`hγ` は $\gamma_{44}\le6.335$ から従うが、$\gamma_{44}\le6.335$ 自体は数値計算による上界で、Lean の中では仮定のままである。

### 18.7 複葉面配置の内部構造（`Biplane.lean`、`Biplane2.lean`）

§5 の補足と §11 の前半を形式化した。仮定は「$Ax=-4x$、$x\cdot x=14$」だけで、$S_\pm$ は $x=\pm1$ の頂点、$T$ は台の外で $S_+$ に隣接点を 1 個持つ頂点、$F$ は持たない頂点（`Splus`, `Sminus`, `Tset`, `Fset`）。Mathlib と §9 のファイルだけに依存する。

| 定理 | 内容 |
|---|---|
| `cn_plus_of_minus`, `cn_minus_of_plus` | $S_-$ の相異なる 2 点は $S_+$ にちょうど 2 個の共通隣接点を持つ（逆も）。$S_+\cup S_-$ が 2-(7,4,2) デザインの接続グラフであること（定理 4 の等号条件） |
| `cn_T_of_plus_minus` | $p\in S_+$, $B\in S_-$ の $T$ 内の共通隣接点は、隣接なら 1 個、非隣接なら 2 個 |
| `equitable_partition` | 分割 $(S_+,S_-,T,F)$ は equitable で、商行列は §5 のもの |
| `F_independent`, `F_nbr_mem_T` | $F$ は独立集合で、$F$ の頂点の隣接点 14 個はすべて $T$ |
| `T_F_nbrs_ne`, `cn_T_of_F_F` | $T$ の頂点の $F$ 内の隣接点 3 個は頂点ごとに異なる。$F$ の相異なる 2 点は $T$ にちょうど 2 個の共通隣接点を持つ（2-(15,3,2) デザイン、重複ブロックなし） |
| `nb_row`, `nb_col`, `nb_row_cases`, `nb_col_cases` | $w\in T$（隣接点 $p\in S_+$, $B\in S_-$）の、行 $T_q$・列 $T^C$ への隣接数。他の行へは $q\not\sim B$ なら 2、$q\sim B$ なら 1。自分の行へは $p\sim B$ なら 0、そうでなければ 1。列も同様 |
| `nb_line_of_F`, `card_line` | $F$ の各頂点は各行・各列にちょうど 2 個の隣接点を持つ。行・列は 10 頂点 |
| `card_edges_T_T`, `card_edges_T_F` | $T$ 内の辺は 315 本、$T$–$F$ 間の辺は 210 本 |
| `line_cn_F_le_one`, `line_F_degree`, `line_F_degree_sum` | 行（列）の 2 頂点を「$F$ に共通隣接点を持つとき」結ぶと 3-正則で辺は 15 本（$G_p$, $G^L$）。$F$ の頂点と辺が一対一に対応する |
| `card_edges_line` | 各行・各列の内部の辺はちょうど 3 本 |

§11 のラベル付けは「$S_+$ を Fano 平面の点、$S_-$ を直線の補集合」としていたが、Lean では座標を入れず、「$q\sim B$ かどうか」で場合分けしている（$p\notin L\iff p\sim B_L$ なので同じ内容）。

**§11 の後半（`Biplane3.lean`）.** 仮定は同じく「$Ax=-4x$、$x\cdot x=14$」。

| 定理 | 内容 |
|---|---|
| `card_vertices` | `IsTarget A` で頂点が 1 つでもあれば $|V|=99$（$14\cdot14=12-14+2|V|$）。このためこのファイルの定理は $|V|=99$ を仮定に取らない |
| `fano_line_card`, `fano_point_card`, `fano_lines_meet`, `fano_points_join` | $B\in S_-$ に隣接しない $S_+$ の点は 3 個（直線 $L$）、相異なる 2 直線はちょうど 1 点で交わり、相異なる 2 点を通る直線はちょうど 1 本。つまり「非隣接」を接続関係とすると $(S_+,S_-)$ は Fano 平面の公理を満たす |
| `F_nbr_unique_nbr`, `card_edges_F_nbrs` | $f\in F$ の近傍 14 点は $T$ に入り、その中の辺は完全マッチング 7 本 |
| `card_edges_T_T_plus`, `_minus`, `_F`, `_T` | $T$ 内の辺 315 本を共通隣接点の所在で分けると、$S_+$ が 21、$S_-$ が 21、$F$ が 105、$T$ が 168（順序対で $42+42+210+336=630$） |
| `card_triangles_T` | $T$ 内の三角形は 56 個（順序つき三つ組 336） |
| `row_pair_cn`, `card_row_pairs`, `card_col_pairs` | 行 $T_p$ の 45 対の内訳: 隣接 3 対、もう一つの共通隣接点が $S_-$ にあるもの 3 対、$F$ にあるもの 15 対、$T$ にあるもの 24 対（列も同様） |
| `nb_row_formula`, `nb_col_formula` | $A\mathbf 1_{T_q}$、$A\mathbf 1_{T^C}$ をすべての頂点で与える式。行・列・$\mathbf 1_T$・$\mathbf 1_F$・$S$ 上のベクトルの一次結合になる |
| `perpU_mulVec`, `perpU_sq` | $v$ が $S$ 上で 0、$F$ 上の和が 0、各行・各列の上の和が 0 なら、$Av$ も同じ条件を満たし、$A(Av)+Av=12v$ |
| `card_edges_TF_TF` | $T\cup F$ の誘導部分グラフの隣接順序対は 1050 個（$\operatorname{tr}A'^2=1050$） |
| `quotientMatrix_spec`, `quotientMatrix_annihilator`, `quotientMatrix_trace` | §5 の商行列 $Q$ について $(Q-14)(Q-3)(Q+4)=0$、$\operatorname{tr}Q=9$ |
| `indOp_indOp_TF` | $T\cup F$ の誘導部分グラフの隣接作用素 $X$ は、$\operatorname{span}\{\mathbf 1_T,\mathbf 1_F\}$ 上で $X^2=9X+42$ |
| `shift_shift_lineSum` | 係数の和が 0 の行・列の一次結合 $\sum_pa_p\mathbf 1_{T_p}+\sum_Bb_B\mathbf 1_{T^B}$ の上で $(X+1)^2=2$ |

§11 の「スペクトルの整合性」のうち Lean に入っているのは上の多項式の恒等式である。$X^2=9X+42$ の根が $\tfrac{9\pm\sqrt{249}}2$、$(X+1)^2=2$ の根が $-1\pm\sqrt2$、$A'^2+A'=12$ の根が $3,-4$ で、商行列の固有値が $14,3,-4,-4$ であること（零化多項式とトレースから従う）は、固有値・重複度の形では述べていない。$U$ の次元 14、$U^\perp$ の次元 71、重複度「各 6」「41 と 30」、interlacing との整合も未形式化（§18.10）。§14 の $AW\subset W$ は、生成元に対する `nb_row_formula`、`nb_col_formula`、`equitable_partition` に含まれているが、「$W$ は $A$ で不変」という一つの定理にはしていない。

### 18.8 一般の $t$（`ShortVectorGeneral.lean`、`ShortVectorGeneral2.lean`）と固有値 3 の等号構造（`ShortVector3.lean`）

§10 の主張を、$A^2=(t^2-t)I-A+2J$ を満たす 0/1 対称行列（srg$(v,t^2-t+2,1,2)$ の隣接行列）と $Ax=-tx$ を満たす整数ベクトル $x$ について形式化した。Mathlib だけに依存する。

| 定理 | 内容 |
|---|---|
| `sq_add_abs_le` | $t\ge1$ で $x_u^2+(2t-1)|x_u|\le x\cdot x$ |
| `le_norm_of_entries` | $t\ge2$、成分が $0,\pm1$、$x\ne0$ なら $2+t(t-1)\le x\cdot x$ |
| `le_norm_or` | $t\ge2$、$x\ne0$ なら $\min(2+t(t-1),\,4t+2)\le x\cdot x$ |
| `le_norm` | $2\le t\le5$、$x\ne0$ なら $2+t(t-1)\le x\cdot x$（$t=2,4,5$ で $4,14,22$） |
| `sq_add_abs_lt` | $t\ge3$、$x_u\ne0$ なら上の不等式は等号にならない（§10 の訂正その 2） |
| `four_mul_add_four_le_norm` | $t\ge3$、$|x_u|\ge2$ なら $4t+4\le x\cdot x$ |
| `norm_eq_structure` | $2\le t\le5$、$x\cdot x=2+t(t-1)$ なら、成分は $0,\pm1$、両方の台は $1+\tfrac{t(t-1)}2$ 点の独立集合、台の各頂点は反対側の台にちょうど $t$ 個の隣接点を持ち、一方の台の相異なる 2 点は他方の台にちょうど 2 個の共通隣接点を持つ（複葉面 2-$(1+\tfrac{t(t-1)}2,t,2)$ の接続グラフ） |
| `norm_eq_twenty_two_structure` | $t=5$ の場合: ノルム 22 なら成分は $0,\pm1$ で台は 11 点ずつ |

§10 の表の「243 頂点のグラフでは等号配置が 0 個、したがって最小ノルムは 24 以上」は、`norm_eq_twenty_two_structure` と `norm_eq_structure` によって「ノルム 22 のベクトルは複葉面 (11,5,2) の配置に限る」が保証されたうえで、配置が無いことを `relatives_biplane.py` の全探索で確かめたものである（探索そのものは Lean の対象外）。

**固有値 3 の等号構造（`ShortVector3.lean`）.** §5 の末尾と §9 で「ノルム 12 の候補は二重三角柱」と書いた部分。

```lean
theorem norm_eq_twelve_structure (hA : IsTarget A) {x : V → ℤ}
    (hx : A *ᵥ x = (3 : ℤ) • x) (h12 : x ⬝ᵥ x = 12) : ...
```

結論は次の連言である: 成分は $0,\pm1$。$+1$ と $-1$ が 6 個ずつ。$S_+$ と $S_-$ の間に辺は無い。$S_+$、$S_-$ はそれぞれ 3-正則グラフを誘導する。各頂点は自分の台の中でちょうど 1 個の三角形に入る。6 頂点の 3-正則グラフで各頂点がちょうど 1 個の三角形に入るものは三角柱だけなので、これは「二重三角柱」を意味する（この最後の同定は Lean では述べていない）。証明は、$d=A\mathbf 1_{S_+}$ について $\sum_u\bigl(d_u^2-d_u+p_ud_u-9p_u\bigr)=2m^2-11m=6$ で各項が非負であることから $S_+$ 上で $d_u=3$ を出し、三角形の個数は $\lambda=1$、$\mu=2$ による上下からの評価と偶奇で決める。

### 18.9 §1 の恒等式、ファイル一覧、検証の記録

**§1 の射影の恒等式（`TcProjections.lean`）.** $P=Q_1/63$、$P''=Q_2/77$ の分母を払った形で、$Q_1^2=63Q_1$、$Q_2^2=77Q_2$、$Q_1Q_2=Q_2Q_1=0$、$11Q_1+9Q_2+7J=693I$（$P+P''+J/99=I$）、対角成分 $(Q_1)_{uu}=28$、$(Q_2)_{uu}=42$（$P_{uu}=4/9$、$P''_{uu}=6/11$）、$(A-3I)^2=21I-7A+2J$。「$K^*=P\mathbb Z^{99}$」は §17 の `dualMap_surjective`、$N^2\equiv0$ は §9 の `N_map_mul_N_map`。

**ファイル.** `lean/` 以下は全部で 33 本、10971 行。§9 の 5 本、§16 の 7 本、§17 の 4 本に、この節の 17 本が加わった。

| ファイル | 行数 | 依存 | 内容 | 節 |
|---|---|---|---|---|
| `TcGroup.lean` | 158 | Tau Ceti | 判別群の群構造 | 18.2 |
| `TcModSevenKernel.lean` | 483 | Tau Ceti | 補題 2 | 18.3 |
| `TcSmith.lean` | 275 | Tau Ceti | Smith 標準形の 7 部分 | 18.3 |
| `TcNonSplit1.lean` | 533 | Tau Ceti | 有限二次加群の 7 部分の符号 | 18.4 |
| `TcNonSplit2.lean` | 286 | Tau Ceti | 非分裂型 | 18.4 |
| `TcNonSplit3.lean` | 111 | Tau Ceti | $a\ne44$ | 18.4 |
| `TcWitt.lean` | 202 | Tau Ceti | Witt 指数の上界 | 18.4 |
| `Blichfeldt.lean` | 315 | Mathlib | Blichfeldt の定理（一般の $\mathbb Z$-格子） | 18.5 |
| `TcBlichfeldt.lean` | 190 | Tau Ceti | 整数格子版と固有格子への適用 | 18.5 |
| `TcBounds.lean` | 467 | Tau Ceti | (R4)(R5)(R6)、表、梯子、条件付き (R4′)、統合定理 | 18.1, 18.6 |
| `TcProjections.lean` | 113 | Tau Ceti | §1 の恒等式 | 18.9 |
| `Biplane.lean` | 800 | Mathlib | 配置: 複葉面、equitable 分割、$F$ 上のデザイン | 18.7 |
| `Biplane2.lean` | 498 | Mathlib | 配置: 行・列の次数、辺の個数、3-正則グラフ | 18.7 |
| `Biplane3.lean` | 1519 | Mathlib | 配置: Fano の公理、辺の分解、三角形、多項式の恒等式 | 18.7 |
| `ShortVectorGeneral.lean` | 418 | Mathlib | 一般の $t$ の不等式 | 18.8 |
| `ShortVectorGeneral2.lean` | 525 | Mathlib | 一般の $t$ の等号構造 | 18.8 |
| `ShortVector3.lean` | 263 | Mathlib | 固有値 3、ノルム 12 の等号構造 | 18.8 |

「依存」が Tau Ceti のファイルも、直接 `import TauCeti...` しているのは一部で、多くは §16・§17 のファイルを経由している。

**検証.** `lean/build_tauceti.sh` が 33 本を依存順にコンパイルする。`.olean/` を消してからの再ビルドで終了コード 0、エラー 0、警告 0。表示させた `#print axioms` は 203 件で、202 件が `propext, Classical.choice, Quot.sound`、1 件（`eleven_Q₁_add_nine_Q₂`）がその部分集合 `propext, Quot.sound`。全ファイルに `sorry`、`admit`、追加の `axiom`、`native_decide`、`unsafe`、`implemented_by`、`set_option` は無い（grep で確認）。大きな自然数の不等式（Blichfeldt の表）と小さな行列の恒等式は `decide`（核による計算）で判定している。

**分担.** `TcBounds.lean`、`TcProjections.lean` と主張文の設計は私、残りの 15 本は補助エージェントが書いた。どのファイルも私が再コンパイルし、主定理の主張文を読んで、依頼した命題と一致することを確認した。補助定理の文面までは全部は読んでいない。

### 18.10 未形式化のまま残っているもの

第 1 部の定理・補題・系のうち、Lean に入っていない主張は次のとおり。

1. **線形計画上界 $\gamma_{44}\le6.335$**（(R4′) の前提）。高精度の数値計算の結果で、厳密な証明書を私は持っていない。Lean では仮定として扱った（§18.6）。「$\min K\le42$」は条件付きのままである。$a\ge18$ のほうは §19 の $a\ge28$（無条件、Lean）に置き換わった。
2. **§3 の「非零不変因子の積は $2\cdot7^{54-a}$」**。7 部分についての結論は `smithNormalForm_add_four` にあるが、積の等式（2 部分と 3 部分を含む）は示していない。
3. **定理 3-2 の Witt 指数の下界**（$a/2-1$ 次元の全等方部分空間の存在）。偶数次元の非退化形式の一般論で、グラフの情報を含まない。上界は `TcWitt.lean` にある。
4. **§4 末尾と §6-4 の種 (genus) に関する注意**（「局所理論からはこれ以上絞れないはず」「各 $a$ で種が決まる」）。種の理論は Mathlib にも Tau Ceti にも無く、もともと証明つきの主張ではない。
5. **§11 のスペクトルを固有値・重複度の形で述べたもの**（$U$ が 14 次元、固有値 $\tfrac{9\pm\sqrt{249}}2$、$-1\pm\sqrt2$ が各 6 重、$U^\perp$ で $3$ と $-4$ が 41 重と 30 重、interlacing）。Lean にあるのは対応する多項式の恒等式まで（§18.7）。$T_p$ の「$y$ 型・$z$ 型」のラベルと Fano 平面との具体的な同型も入れていない（公理の形でだけ示した）。
6. **等号構造の最後の同定**。「6 頂点の 3-正則グラフで各頂点がちょうど 1 個の三角形に入るものは三角柱」（§18.8）、および定理 4 の逆向き（配置があれば $\mathbf 1_{S_+}-\mathbf 1_{S_-}$ が固有ベクトルになること。Rayleigh 商から従うがノートでも主張していない）。
7. **計算による部分**。§5 の「参考」（$15\times99$ ブロックの階数。結論は $a\ge16$ に含まれる）、§7 の検算、§10 の全探索、§12–§13 の SAT 探索、§14 の $W$ 上の格子の行列式と LLL、§15 の調査。これらは定理ではなく計算・探索の記録で、Lean の対象にしていない。

第 1 部の (R1)〜(R6)、補題 1・2、定理 3・4、系 5 は、上の 2・3 の補足的な記述を除いてすべて Lean の定理になっている（(R4′) は 1 のとおり条件付き）。Lean が保証するのは形式化した主張文であり、それが意図どおりかどうかは定義（`Conway99.IsTarget`、`G.IsSRGWith 99 14 1 2`、`eigenLattice`、`rankSeven`、Tau Ceti の `determinant`・`minimum`・`DiscriminantGroup`）を読んで判断する必要がある。目標グラフの存在・非存在について新しく分かったことは無い。

## 19. 双対ベクトルを使う線形計画限界: $a\ge30$（Lean）

§5 と §18.5 の評価（Blichfeldt、Hermite 定数の線形計画上界）は $K$ について「$\min K\ge14$」しか使っていない。ところが $K^*=P\mathbb Z^{99}$（§17 の `dualMap_surjective`）なので、$K^*$ の短いベクトルは大量に、しかもノルムつきで分かっている。Cohn–Elkies 型の Poisson 和公式の議論にこの情報を足すと、$\det K=9\cdot7^a$ の下界、つまり $a$ の下界がかなり改善する。この節はその記録である。**目標グラフの存在・非存在は依然として決まらない。**

### 19.1 不等式

**命題 19-1.** $L\subset\mathbb R^n$ を格子、$f$ を Schwartz 関数とし、$L$ の 0 でない点で $f\le0$、$L^*$ の点で $\hat f\ge0$ とする。$S\subset L^*\setminus\{0\}$ を有限集合とすると

$$\operatorname{covol}(L)\,f(0)\ \ge\ \hat f(0)+\sum_{y\in S}\hat f(y).$$

*証明.* Poisson の和公式 $\sum_{x\in L}f(x)=\operatorname{covol}(L)^{-1}\sum_{y\in L^*}\hat f(y)$ で、左辺は $f(0)$ 以下、右辺は $S\cup\{0\}$ 以外の項を捨てても小さくなるだけである。∎

$S=\varnothing$ なら通常の球充填の線形計画限界である。ここでは $S$ に既知の双対ベクトルを入れる。

$f(x)=p(\pi\lVert x\rVert^2)\,e^{-\pi\alpha\lVert x\rVert^2}$（$p$ は実多項式、$\alpha>0$）と取る。$h=n/2$ として

$$\hat f(y)=\alpha^{-h}\,q(\pi\lVert y\rVert^2)\,e^{-\pi\lVert y\rVert^2/\alpha},\qquad q(Y)=\sum_k a_k\,\alpha^{-k}\,\Lambda_k(Y/\alpha)\quad\Bigl(p=\sum_k a_kX^k\Bigr),$$

$$\Lambda_0=1,\qquad \Lambda_{k+1}=(k+h-X)\Lambda_k+X\Lambda_k'\qquad(\Lambda_k=k!\,L_k^{(h-1)},\ \text{Laguerre 多項式}).$$

**系 19-2.** $A$ を目標グラフの隣接行列、$\mathrm{qf}(z):=27\,z\cdot z-9\,z^{\mathsf T}Az+(\sum_uz_u)^2=63\lVert Pz\rVert^2$ とする。実多項式 $p$ と $\alpha>0$ が

- (C1) 整数 $m\ge14$ で $p(\pi m)\le0$、
- (C2) $Y\ge0$ で $q(Y)\ge0$（$h=22$）

を満たし、$Z\subset\mathbb Z^{99}$ が有限集合で $z\mapsto Pz$ が $Z$ 上単射かつ 0 を取らないなら

$$3\cdot7^{a/2}\,p(0)\ \ge\ \alpha^{-22}\Bigl(q(0)+\sum_{z\in Z}q\bigl(\tfrac{\pi\,\mathrm{qf}(z)}{63}\bigr)\,e^{-\pi\,\mathrm{qf}(z)/(63\alpha)}\Bigr).$$

*証明.* 命題 19-1 を $L=K$（階数 44、$\operatorname{covol}=\sqrt{\det K}=3\cdot7^{a/2}$、0 でないベクトルのノルムは 14 以上の整数）、$S=PZ$ に使う。∎

### 19.2 既知の双対ベクトルとそのノルム

$Z_k$ を「成分が $0,\pm1$ で、0 でない成分がちょうど $k$ 個」のベクトル全体とする（$|Z_k|=2^k\binom{99}{k}$）。$z\in Z_k$ の台の中の辺のうち両端の符号が同じものを $e_+$ 本、違うものを $e_-$ 本、$s=\sum z_u$ とすると

$$\mathrm{qf}(z)=27k-18(e_+-e_-)+s^2 .$$

したがって $Z_k$ 上の $\mathrm{qf}$ の分布は「$k$ 頂点の誘導部分グラフの個数」から決まる。

- $k\le3$: 辺 693、三角形 231、道 8316、辺＋孤立点 49896、空 98406。
- $k=4$: $K_4$ と菱形（$K_4-e$）は無い（$\lambda=1$）。$C_4$ 2079、三角形＋尾 8316、三角形＋孤立点 13860、爪 27720、$P_4$ 91476、$P_3$＋孤立点 507276、$2K_2$ 126819、$K_2+2K_1$ 1517670、空 1469160（合計 $\binom{99}{4}=3764376$）。一般の $(n,k,1,2)$ での式は `lp/test_bvls.py` の `formulas4` にあり、Berlekamp–van Lint–Seidel グラフ srg(243,22,1,2) の全数え上げと一致した。
- $k=5$: これもパラメータだけで決まる。理由は「相異なる 3 頂点の共通隣接点は高々 1 個」（共通隣接点が 2 個 $d\ne e$ あれば $d,e$ の共通隣接点が 3 個になり $\lambda=1$、$\mu=2$ に反する）。計算は準同型の個数の漸化式（次数 0・1・2 の頂点の消去と、$\lambda=1$ による同一視）と Möbius 反転で行った（`lp/subgraph_counts.py`。Paley(9) の 3・4・5 頂点の全数え上げと一致）。
- $k=6$: **決まらない。** 上の漸化式が最初に止まるのは三角柱で、三角柱の個数はパラメータから決まらない。

得られた表（$\mathrm{qf}$ の値: ベクトルの個数）:

| 層 | 表 |
|---|---|
| $Z_1$ | 28: 198 |
| $Z_2$ | 40: 1386、54: 8316、58: 8316、72: 1386 |
| $Z_3$ | 36: 462、54: 16632、64: 99792、72: 99792、82: 623700、90: 196812、100: 200970、118: 16632 |
| $Z_4$ | 52: 20790、58: 27720、70: 266112、72: 253638、76: 1031184、88: 1268190、90: 3218292、94: 6602904、106: 3035340、108: 10869012、112: 14846832、124: 2938320、126: 6503112、130: 6519744、144: 1555092、148: 1031184、162: 182952、166: 55440、180: 4158 |
| $Z_5'$（符号が混ざった 5 個） | 64: 110880、72: 1043658、82: 5197500、90: 14586264、100: 58519692、108: 75401172、118: 263556216、126: 201513312、136: 522560808、144: 261554832、154: 395949708、162: 129499524、172: 148451688、180: 28611198、190: 32149656、198: 2910600、208: 3800412、216: 110880、226: 166320 |

$Z_5'$ は $Z_5$ から「5 成分が全部同じ符号」のものを除いた集合（$30\binom{99}{5}=2145694320$ 個）。除く理由は次の補題の (c)。

**補題 19-3（相異性）.**
(a) $z\ne z'$ がともに $Z_0\cup\dots\cup Z_4$ に属すなら $Pz\ne Pz'$。特に $z\ne0$ なら $Pz\ne0$。
(b) $Z_1\cup\dots\cup Z_4\cup Z_5'$ の上でも $z\mapsto Pz$ は単射で、0 を取らない。
(c) $Z_5$ 全体では単射とは限らない。衝突が起き得るのは $z=\mathbf 1_T$（$|T|=5$）と $z'=-\mathbf 1_{S\setminus T}$ の組（とその符号反転）で、$S$ が「$A\mathbf 1_S=3\cdot\mathbf 1_S+\mathbf 1$」を満たす 9 点集合のときに限る。

*証明.* $v=z-z'$、$s=\sum_uv_u$ とおく。$Pv=0$ は $27v-9Av+s\mathbf 1=0$ と同値で、各成分から $9\mid s$、したがって $Av=3v+\tfrac s9\mathbf 1$。
(a) $|s|\le\sum|v_u|\le8$ なので $s=0$、$Av=3v$。$v\cdot v\le2\sum|v_u|\le16<18$ で、ノルム 18 未満の 3-固有ベクトルの成分は $0,\pm1$（§18.8 の `entries_small`）だから $v\cdot v=\sum|v_u|\le8<12$。$\min K''\ge12$ より $v=0$。
(b) $Z_5'$ の元は $|\sum z_u|\le3$、$Z_k$（$k\le4$）の元は $|\sum z_u|\le4$ なので $|s|\le8$、やはり $s=0$、$Av=3v$、$\sum|v_u|\le10$。$|v_u|=2$ の成分があると $\sum_{w\sim u}v_w=3v_u=\pm6$ から $v_u$ と同符号の成分の絶対値の和が 8 以上、$s=0$ から逆符号の側も 8 以上で $\sum|v_u|\ge16$ となり矛盾。よって成分は $0,\pm1$、$v\cdot v\le10<12$ で $v=0$。
(c) 台が 5 以下なら $|s|\le10$ なので $s\in\{0,\pm9\}$。$s=0$ は (b) と同じ議論で排除される。$s=9$ なら $v\ge0$ の成分の和が 9 で $z$ は全部 $+$、$z'$ は全部 $-$、台の大きさは $(5,4)$ か $(4,5)$、$v=\mathbf 1_S$ で $A\mathbf 1_S=3\mathbf 1_S+\mathbf 1$。∎

(c) の 9 点集合は「$S$ の各点は $S$ 内に隣接点 4 個、$S$ の外の各点は $S$ 内に隣接点ちょうど 1 個」という完全符号で、存在するかどうかは分からない。

### 19.3 証明書

(C1)(C2) を満たす $p$ は数値的な線形計画（正規化した Laguerre 基底、行列は mpmath の 60 桁で構成、HiGHS の倍精度で解く。`lp/dual_lp.py`）で探し、係数を有理数に丸めてから、**有理数の厳密計算だけ**で条件を検査した（`lp/make_cert.py`、`lp/make_cert5.py`）。

- (C1) は $X\ge X_0:=1099/25=43.96\ (<14\pi=43.982\ldots)$ で $p\le0$ の形で示す。
- (C1)(C2) の検査は二通り: Sturm 列による実根の個数（sympy）と、Lean に移すための初等的な検査（区間 $[c,c+\eta]$ 上で $P(c+u)=\sum b_ju^j$ と Taylor 展開し、$b_0-\sum_{j\ge1}\max(-b_j,0)\eta^j\ge0$ を確かめる。最後の区間は全係数 $\ge0$）。
- 値の検査は、$\pi$ の有理数による上下からの評価、$e^{-t}\ge\sum_{j<2N}(-t)^j/j!$、$q$ の区間上の下界（同じ Taylor 展開）を使う。

| 証明書 | 使う層 | 次数 | $\alpha$ | 示す不等式 | 左辺/右辺 |
|---|---|---|---|---|---|
| `lp/certificate_final_frozen.json` | $Z_1,\dots,Z_3$ | 15 | $9/20$ | 系 19-2 の右辺 $>3\cdot7^{12}$ | 1.765 |
| 同上 | $Z_1,\dots,Z_4$ | 15 | $9/20$ | 右辺 $>3\cdot7^{13}$ | 1.343 |
| `lp/certificate5_frozen.json` | $Z_1,\dots,Z_4,Z_5'$ | 23 | $9/20$ | 右辺 $>3\cdot7^{14}$ | 1.100 |

どれも $p(0)=1$ に正規化してあり、$q(0)\ge0$ の項は捨てている。右辺 $>3\cdot7^{b}$ なら $7^{a/2}>7^{b}$、すなわち $a>2b$ で、$a$ が偶数（(R2)）なので $a\ge2b+2$。

### 19.4 結果

| 使う層 | 線形計画の数値（$a\ge$） | 厳密に示したこと | 状態 |
|---|---|---|---|
| なし | 16.43 | — | 既存の (R4) $a\ge16$（Blichfeldt、Lean） |
| $Z_1$ | 20.79 | — | 数値のみ |
| $Z_1,Z_2$ | 23.34 | — | 数値のみ |
| $Z_1$–$Z_3$ | 25.31 | **$a\ge26$** | Lean: `Conway99T.twentysix_le_rankSeven` |
| $Z_1$–$Z_4$ | 26.98（次数 31）、26.57（次数 19） | **$a\ge28$** | Lean: `Conway99T.twentyeight_le_rankSeven` |
| $Z_1$–$Z_4,Z_5'$ | 28.09〜28.15（次数 23〜27） | **$a\ge30$** | Lean: `Conway99T.thirty_le_rankSeven`（§19.10） |

「数値」の列は倍精度の線形計画の最適値で、証明ではない（丸めた解の違反量は $10^{-4}$ 程度）。厳密な結論は §19.3 の証明書による。

したがって新しい必要条件は

$$\textbf{(R7)}\qquad a\ \ge\ 28,\qquad\text{すなわち}\quad \operatorname{rank}_{\mathbb F_7}(A-3I)\ \ge\ 29\qquad(\text{Lean で検証済み}),$$

$$\textbf{(R7′)}\qquad a\ \ge\ 30,\qquad \operatorname{rank}_{\mathbb F_7}(A-3I)\ \ge\ 31\qquad(\text{Lean で検証済み。§19.10}).$$

(R2) と合わせると $a\in\{30,32,\dots,42\}$（Lean）。どちらも私の導出で、人による査読は受けていない。条件付きだった (R4′)（$a\ge18$）は (R7) に含まれるので、$\gamma_{44}$ の数値上界への依存は無くなった。(R6) と組み合わせた新しい結論は無い（誘導部分グラフの階数は上からしか抑えられない）。

### 19.5 Lean での形式化

`lean/` に次のファイルを加えた（§18.9 の 33 本に続く分）。

| ファイル | 行数 | 依存 | 内容 |
|---|---|---|---|
| `LPDefs.lean` | 68 | Mathlib | $\Lambda_k$（`lag`）、$q$（`dualPoly`）、`qf`、$Z_k$（`signedLayer`）、$Z_1$〜$Z_4$ の表（`layerTable1`〜`4`）、`tableSum` |
| `LPBound.lean` | 371 | Tau Ceti | 命題 19-1 を $f=p(\pi\lVert x\rVert^2)e^{-\pi\alpha\lVert x\rVert^2}$ について述べた `Conway99LP.lp_bound`。Fourier 変換の計算（単項式×Gauss 関数）と、Tau Ceti の格子の Poisson 和公式 `SchwartzMap.tsum_eq_tsum_dual_fourier` を使う |
| `LPSmall.lean` | 685 | Mathlib | 補題 19-3 (a)（`Qv_injOn_small`、`Qv_ne_zero_of_small`）、$Z_1$〜$Z_3$ の表（`sum_layer1`〜`3`） |
| `LPSmall4a`〜`d.lean`、`LPSmall4.lean` | 1738 | Mathlib | $Z_4$ の表（`sum_layer4`）。順序つき 4 点組の隣接パターン 64 通りの個数を $A^2=12I-A+2J$ から導く |
| `LPCert1.lean`、`LPCert2.lean`、`LPCert.lean` | 769 | Mathlib | 整数係数リスト上の検査器（Taylor 展開による符号の検査）と次数 15 の証明書: `certP_nonpos`、`certQ_nonneg`、`cert_value3`、`cert_value4` |
| `TcLPBound.lean` | 198 | Tau Ceti | 系 19-2: `Conway99T.lp_bound_neg_four`（$K$ の Euclid 空間への実現、$\lVert Pz\rVert^2=\mathrm{qf}(z)/63$、余体積 $=\sqrt{9\cdot7^a}$） |
| `TcLPFinal.lean` | 161 | Tau Ceti | `twentysix_le_rankSeven`、`twentyeight_le_rankSeven`、グラフ版 `rankSeven_mem_range` |

主定理（`TcLPFinal.lean`）:

```lean
theorem Conway99T.twentyeight_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    28 ≤ rankSeven A

theorem Conway99T.rankSeven_mem_range (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    28 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ)
```

証明の流れは §19.1〜§19.3 のとおり: `lp_bound_neg_four` に $Z=Z_1\cup\dots\cup Z_4$、次数 15 の証明書を入れ、表で和を書き換えて `cert_value4`（$3\cdot7^{13}<\alpha^{-22}\sum\cdots$）と比べ、$\sqrt{9\cdot7^a}>3\cdot7^{13}$ から $a>26$、偶数性で $a\ge28$。

Lean 側の証明書は `lp/certificate_final_frozen.json` の係数をそのまま使うが、検査に使う定数は Lean 用に取り直してある（$\pi\in(3.1415,3.1416)$、$e^{-40\pi/567}\ge0.8012$、区間の分点は格子上に再生成。`lp/gen_lean_lpcert.py`）。多項式の符号と数値の不等式は整数の計算に帰着させ、`decide +kernel`（核による計算。`native_decide` ではない）で判定している。

**検証（2026-12-04）.** `lean/.olean/` を消してから `lean/build_tauceti.sh` で 68 本（§18.9 の 33 本＋上の 13 本＋§19.10 の 22 本、合計 32284 行）を依存順に再コンパイルした。終了コード 0、エラー 0、警告 0。表示させた `#print axioms` は 248 件で、すべて `propext, Classical.choice, Quot.sound` の部分集合（ログの写し: `lp/full_rebuild_2026-12-04.log`）。新しいファイルにも `sorry`、`admit`、追加の `axiom`、`native_decide`、`unsafe`、`implemented_by`、`set_option` は無い（grep で確認）。

**分担.** `LPDefs.lean`、`TcLPBound.lean`、`TcLPFinal.lean` と各ファイルの主張文の設計は私、`LPBound.lean`、`LPSmall*.lean`、`LPCert*.lean` は補助エージェントが書いた。どれも私が再コンパイルし、主定理の主張文を読んで依頼どおりであることを確認した。補助定理までは全部は読んでいない。最終定理 `twentyeight_le_rankSeven` の主張文に現れる定義は `Conway99.IsTarget` と `rankSeven` だけで、証明書や表の定義が意図と違っていても結論の正しさには影響しない（核が検査するのは最終的な主張文である）。

### 19.6 プログラムの検算

グラフが存在する場合に同じプログラムを走らせ、下界が真の値を超えないことを確かめた。

- Paley(9)（$=K_3\times K_3$）: 固有格子の $\sqrt{\det}$ の真値 9 に対し、線形計画の値は 8.83。
- Berlekamp–van Lint–Seidel グラフ srg(243,22,1,2)（同じ $\lambda=1,\mu=2$ の系列。`lp/test_bvls.py` で構成）: 該当する固有格子の行列式は $3^{169}$。同じ方法の下界は指数にして 39〜57 で、矛盾しない。台 4 以下で射影の衝突が無いことも直接確かめた。
- 層の表は、4 頂点については BvLS の全数え上げ、5 頂点については Paley(9) の全数え上げで、漸化式による値と一致した。目標グラフそのものの表を全数え上げで確かめることはできない（グラフが無い）。$Z_1$〜$Z_4$ の表は Lean の定理になっている。

### 19.7 関連する数値実験（証明ではない）

いずれも倍精度の線形計画の最適値で、証明書は作っていない。

**最小ノルムを仮定した場合.** $\min K\ge m$ を仮定すると（$Z_1$〜$Z_4$、次数 19）:

| $m$ | 14 | 16 | 18 | 20 | 22 | 24 | 26 | 28 | 30 |
|---|---|---|---|---|---|---|---|---|---|
| $a\ge$ | 26.6 | 28.4 | 29.9 | 31.1 | 32.2 | 33.2 | 33.9 | 35.0 | 35.7 |

$Z_5'$ も入れると（次数 23）:

| $m$ | 14 | 16 | 18 | 20 | 22 | 24 | 26 | 28 | 30 | 32 |
|---|---|---|---|---|---|---|---|---|---|---|
| $a\ge$ | 28.1 | 29.6 | 30.8 | 31.9 | 32.4 | 33.6 | 33.3 | 35.1 | 34.9 | 36.4 |

（真の最適値は $m$ について単調のはずなので、26 と 30 の値は数値計算の不調である。）§5 の表（梯子）の改良版に当たる。たとえば「$a=30$ なら $\min K\le16$」「$a\le32$ なら $\min K\le20$」が読み取れる（いずれも数値で、証明書は作っていない）。

**ほかの格子.**

- $K''$（階数 54、$\min\ge12$、$\det=11\cdot7^a$、双対ベクトル $P''z$、$77\lVert P''z\rVert^2=44\,z\cdot z+11\,z^{\mathsf T}Az-2(\sum z)^2$）: 台 4 以下で $a\ge22$ 程度。$K$ より弱い。
- $M=\mathbb Z^{99}\cap K^\perp$（階数 55、$\det M=\det K$、$\min M\ge9$）: $a\ge16$ 程度。弱い。
- $K^{(7)}:=\sqrt7\,(K^*\cap\tfrac17K)$（偶格子、階数 44、$\det=9\cdot7^{44-a}$）: こちらは $a$ の**上界**の側になるが、$\min K^{(7)}$ が分からないので仮定つきである。「$\min K^{(7)}\ge8$ なら $a\le40$」程度（$\min\ge6$ 以下の仮定では 44 より良い上界は出なかった）。言い換えると、$a=42$ なら $K\cap7K^*$ にノルム 42 以下の 0 でないベクトルがあることになるが、これを排除する手段は持っていない。

### 19.8 この方法の限界

1. **得られるのは $a$ の下界だけである。** $a$ の上界は (R2) の 42 で、存在を否定するには $a\ge44$ まで押し上げる必要がある。層を増やしたときの数値は 20.8、23.3、25.3、27.0、28.1 と伸びが鈍っている。
2. **$Z_6$ 以降はパラメータだけでは決まらない。** 6 頂点の誘導部分グラフの個数には自由度がある（最初は三角柱の個数）。さらに $Z_6$ では射影の衝突が実際に起こり得る: ノルム 12 の 3-固有ベクトル $\mathbf 1_{S_+}-\mathbf 1_{S_-}$（§18.8 の二重三角柱）があると $P\mathbf 1_{S_+}=P\mathbf 1_{S_-}$ になる。$\hat f\ge0$ なので「個数の下界」と「衝突の個数の上界」があれば使えるが、そこまではやっていない。手計算で分かったことだけ記す: (i) 三角柱の個数 $\pi$ は $\pi\le 231\cdot12/2=1386$（三角形 $\{a,b,c\}$ と $a$ の隣接点 $a'$ を決めると、$a'$ と $b$、$a'$ と $c$ の $a$ 以外の共通隣接点 $b',c'$ が一意に決まる）。6 頂点で新しく現れる自由度はこれだけのはずで（$K_{3,3}$ の個数は「3 点の共通隣接点は高々 1 個」から決まる）、$Z_6$ の表は $|Z_6|\approx7\times10^{10}$ に対して相対的にごくわずかしか動かない。(ii) 台 6 以下での衝突は、$s=0$ の場合は二重三角柱 $v=\mathbf 1_{S_+}-\mathbf 1_{S_-}$ の 12 点を 6 点ずつに分ける $z=v|_X$、$z'=-v|_{X^c}$ に限る。ところがこの $z$ はノルムが小さく（$X=S_+$ なら $\mathrm{qf}=36$）、重み $e^{-\pi\,\mathrm{qf}/(63\alpha)}$ が典型的な $Z_6$ の元の $10^3$〜$10^6$ 倍になる。二重三角柱の個数を $\pi^2$ で抑える程度の粗い評価では $Z_6$ の寄与が全部消えてしまうので、二重三角柱の個数の良い上界が必要になる。
3. **原理的な理由.** $K^*\cong\mathbb Z^{99}/M$ なので、半径を決めたときの $K^*$ の点の個数は $a$ で決まる。この方法は「相異なる剰余類を数えて $a$ を下から抑える」もので、衝突の構造（$M$ の短いベクトル、つまりノルムの小さい 3-固有ベクトルと補題 19-3 (c) の 9 点集合）が分からない限り、真の値には届かない。グラフが存在するなら、どれだけ精密化しても下界はその $a$ で止まる。

### 19.9 先行研究との関係（2026-12-04 に調査）

調査は補助エージェントによるもので、私自身は各文献の全文を読んでいない。

- **GitHub `amazing-source/strongly-regular-graphs-research`**（コミット 2e460b88、`papers/rank7/rank7.tex`、著者名は Djematene）: $\Lambda^\#/\Lambda\cong\mathbb Z/9\oplus(\mathbb Z/7)^{\alpha}$、$\alpha$ は偶数で 42 以下、という本ノートの (R1)(R2) と重なる結果が独立に書かれている。さらに 1 頂点の近傍から作る $84\times84$ 行列 $M_x$ について $\operatorname{rank}_{\mathbb F_7}(A-3I)=15+\operatorname{rank}_{\mathbb F_7}M_x$ を示し、手計算で $\operatorname{rank}M_x\ge8$（本ノートの記号で $a\ge22$）、全探索の計算で $\ge10$（$a\ge24$）を得ている。補助エージェントが計算を再現し、一致を報告した。Lean による形式化は無い。**したがって (R1)(R2) と「$a\ge16$ より良い下界」は本ノートが最初ではない。** (R7)(R7′) の $a\ge28$、$a\ge30$ は方法が違い（格子の線形計画限界）、数値としてはこれより強い。
- 球充填の線形計画限界（Cohn–Elkies）や、格子の短いベクトルとデザインを結ぶ Venkov・Nebe らの方法を、強正則グラフの固有格子に既知の双対ベクトルつきで使った例は、検索した範囲では見つからなかった。無いことの証明にはならない。
- 目標グラフの存在問題そのものは未解決のままである（Brouwer の表は「?」）。2026 年のプレプリントとして Thakkar–Severini（arXiv:2608.11211、§15）、Natal–Al-saadi（arXiv:2610.16266、1 頂点を除いた 84 頂点部分のスペクトル）などがあるが、どれも決着には至っていない。

### 19.10 $a\ge30$ の Lean 化

(R7′) も Lean の定理になった。追加したファイル（22 本）:

| ファイル | 行数 | 内容 |
|---|---|---|
| `LPDefs5.lean` | 28 | $Z_5'$（`mixedLayer5`: 0 でない成分が 5 個で $\lvert\sum z_u\rvert\le4$）と表 `layerTable5` |
| `LPSmallInj5.lean` | 133 | 補題 19-3 (b): `Qv_injOn_small5`、`Qv_ne_zero_of_small5` |
| `LPCert5a.lean`、`LPCert5.lean` | 439 | 次数 23 の証明書（名前空間 `Conway99LP.C5`）: `cert_value5`（$3\cdot7^{14}<\alpha^{-22}\sum\cdots$）。定数は $\pi\in(3.141592,3.141593)$、$e^{-40\pi/567}\ge0.8012124502$。生成スクリプトは `lp/gen_lean_lpcert5.py` |
| `LPSmall5a`〜`c`、`w1`〜`w5`、`p1`〜`p4`、`s1`〜`s4`、`LPSmall5.lean`（17 本） | 16577 | $Z_5'$ の表 `sum_layer5`。順序つき 5 点組の隣接パターン 1024 通りの個数を導く。鍵は「相異なる 3 頂点の共通隣接点の個数 $t$ は $t^2=t$ を満たす」（`t3_mul_self`）で、1 組の隣接条件を外した個数（`flip10` の右辺 `R5`）が 4 点組の個数で書ける。大半は生成したファイル |
| `TcLPFinal5.lean` | 146 | `layers5_le_sqrt`、`thirty_le_rankSeven`、グラフ版 `rankSeven_mem_range'` |

```lean
theorem Conway99T.thirty_le_rankSeven (hA : Conway99.IsTarget A) (hcard : Fintype.card V = 99) :
    30 ≤ rankSeven A

theorem Conway99T.rankSeven_mem_range' (h : G.IsSRGWith 99 14 1 2) :
    Even (rankSeven (G.adjMatrix ℤ)) ∧
    30 ≤ rankSeven (G.adjMatrix ℤ) ∧ rankSeven (G.adjMatrix ℤ) ≤ 42 ∧
    (eigenLattice (G.adjMatrix ℤ) (-4)).determinant = 9 * 7 ^ rankSeven (G.adjMatrix ℤ)
```

検証は §19.5 の「検証」に書いたクリーン再ビルド（68 本）に含まれている。`LPDefs5.lean`、`TcLPFinal5.lean` と主張文は私、残りは補助エージェントが書き、私が再コンパイルして主定理の主張文と公理を確認した。$Z_5'$ の表（§19.2）はこれで Python の漸化式とは独立に検証されたことになる。

Lean の中で大きな計算をしている箇所は、証明書の検査（`decide +kernel`）と、1024 通りのパターンごとの補題（`decide`、`norm_num`、`ring`、`linarith`）である。どちらも核が検査する。

## 20. 指数 3 の拡大格子とレベル 7 の保型形式: $a\ge34$（計算機援用、Lean 未検証）

この節の結論は、テータ級数の保型性と保型形式の空間の次元公式（どちらも古典的な定理）を使う。線形計画の結論はすべて有理数の厳密計算による証明書で確かめたが、**Lean では検証していない。人による査読も受けていない。**（このうち $a=30$ の排除だけは、別の証明を §21 で Lean 化した。）

### 20.1 格子 $\Lambda$

$v_0 := Q_1e_u = 27e_u-9Ae_u+\mathbf 1\in K$ は $v_0\equiv\mathbf 1\pmod 9$ を満たす。

$$\Lambda := K+\mathbb Z\cdot\tfrac{v_0}{3} = \bigl\{\tfrac v3 : v\in K,\ v\equiv c\,\mathbf 1 \pmod 3,\ c\in\{0,\pm1\}\bigr\}.$$

$v_0/3=21Pe_u\in K^*$ で、$K^*/K\cong\mathbb Z/9\oplus(\mathbb Z/7)^a$ の位数 3 の部分群に対応する（§2 の記号では $\Lambda=K+21K^*$）。

- **偶格子.** $x\in K$ に対して $x\cdot\tfrac{v_0}3=21x_u\in\mathbb Z$、$\bigl|\tfrac{v_0}3\bigr|^2=441\cdot\tfrac49=196$。
- **行列式とレベル.** $[\Lambda:K]=3$ なので $\det\Lambda=7^a$。$\Lambda^*/\Lambda\cong(\mathbb Z/7)^a$、$\Lambda^*$ のノルムは $\tfrac27\mathbb Z$ に入る。つまり $\Lambda$ はレベル 7。
- **最小ノルム.** $\Lambda\setminus K$ の元は $v/3$（$v\in K$、全成分が $\equiv1$ または全成分が $\equiv-1 \pmod 3$）。$\sum v_u=0$ だから $v\cdot v\ge 66\cdot1+33\cdot4=198$、ノルムは 22 以上。したがって $\min\Lambda\ge14$ で、ノルム 20 以下のベクトルは $K$ のものと一致する。
- **双対.** $Pz\in\Lambda^*\iff 3\mid\sum_u z_u\iff 9\mid\mathrm{qf}(z)$。このとき $|Pz|^2=\mathrm{qf}(z)/63=2l/7$、$l=\mathrm{qf}(z)/18$。§19.2 の表（Lean で検証済み）のうち $18\mid\mathrm{qf}$ の行がそのまま $\Lambda^*$ のベクトルの個数の下界になる:

| $l$（ノルム $2l/7$） | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|
| 個数の下界 | 462 | 24948 | 1398474 | 18001368 | 86270184 | 208016424 |

$l=2$ の 462 個は三角形 $T$ の $\pm P\mathbf 1_T$ である。

### 20.2 テータ級数と線形計画

$\theta_\Lambda(\tau)=\sum_{x\in\Lambda}q^{x\cdot x/2}=\sum_nA_nq^n$ は、階数 44、レベル 7、行列式が平方数の偶格子のテータ級数だから $M_{22}(\Gamma_0(7))$（自明な指標）に入る。この空間は **15 次元**である（$\Gamma_0(7)$ は指数 8、種数 0、尖点 2 個、位数 3 の楕円点 2 個）。Poisson 和公式から

$$-\,\tau^{-22}\theta_\Lambda(-1/\tau) = 7^{-a/2}\,\theta_{\Lambda^*}(\tau),\qquad \theta_{\Lambda^*}=\sum_l B_l\,q^{l/7}.$$

したがって $(A_n)$, $(B_l)$ は 15 個の未知数の一次式で、次を満たす。

- $A_0=1$、$A_1=\dots=A_6=0$、$A_n\ge0$。
- $B_0=1$、$B_l\ge(\text{§20.1 の下界})$。
- $A_7\le U_7$、$A_8\le U_8$（§20.3）。
- $B_{7n}\ge A_n$、$A_{7l}\ge B_l$（$\Lambda\subset\Lambda^*$、$7\Lambda^*\subset\Lambda$）。

空間の基底は $\theta_b^{2m}E_4(\tau)^iE_4(7\tau)^jE_6(\tau)^kE_6(7\tau)^l$（$2m+4i+4j+6k+6l=22$、$\theta_b$ は二元形式 $x^2+xy+2y^2$ のテータ級数）の 81 個から 15 個を選んだ。階数が 15 になること、$S$ 変換の行が正しいことは、構成に使っていない格子 $A_6^6\oplus E_8$（行列式 $7^6$）のテータ級数と双対のテータ級数を直接数えて照合した（`lp/level7/check_lam.py`、141 個と 261 個の係数が一致）。

### 20.3 ノルム 14 と 16 のベクトルの個数

**ノルム 14.** 定理 4 より $x=\mathbf 1_{S_+}-\mathbf 1_{S_-}$（複葉面配置）。$S_-$ の頂点 $t$ ごとに、$t$ に隣接しない $S_+$ の 3 点（Fano 平面の直線）が決まる。この 3 点は独立で、配置全体を決める（3 点のうち 2 点ずつの共通隣接点が $S_-$ の 6 点、それらの共通隣接点が $S_+$ の残り 4 点、最後に $t$）。グラフの独立な 3 点集合は $\binom{99}3-693\cdot97+9009-231=98406$ 個、1 つの配置は直線を 7 本持つので

$$A_7\le U_7:=98406/7=14058.$$

**ノルム 16.** 成分は $0,\pm1$ に限る（$\pm2$ の成分があると隣接点の和が $\mp8$ で、ノルムと $\sum x_u=0$ に矛盾する）。$x=\mathbf 1_{S_+}-\mathbf 1_{S_-}$、$|S_\pm|=8$。定理 4 と同じ数え上げで $S_\pm$ は独立、各頂点は反対側にちょうど 4 個の隣接点を持ち、同じ側の 2 点の反対側での共通隣接点は 2 個以下。つまり「8 点、大きさ 4 のブロック 8 個、各点は 4 ブロック、2 点を含むブロックは 2 個以下、2 ブロックの共通点は 2 個以下」の配置の接続グラフである。計算機で列挙すると同型類は **5 種類**（ラベルつき 15750 個。自己同型群の位数は 192, 16, 6, 32, 8 で、1 番目は 4 次元立方体）。

各型の誘導部分グラフとしての埋め込みの個数を、次の規則で上から押さえた（`lp/level7/norm16b.py`）。

- 最初の 1 点: 99 通り。
- 既知の頂点 $u$ の、配置内の新しい隣接点: $u$ の既知の隣接点が $k$ 個なら $14-2k$ 通り以下（既知の隣接点と、それらと $u$ の共通隣接点を除く）。
- 同じ側の既知の 2 点が配置内に共通隣接点を 2 個持つとき: それはグラフでの共通隣接点 2 個そのもの（片方が既知なら残りは決まる。両方未知なら 2 通り）。配置内の共通隣接点が 1 個のとき: 2 通り。

積が最小になる順序を全探索し、自己同型の位数で割ると、型ごとに 6930、10395、27720、83160、20790。

$$A_8\le U_8:=148995.$$

（その後 §23 で、型の分類を使わない証明により $A_8\le6930$ に改良し、Lean で検証した。以下の §20.4 の結論は 148995 のままで成り立つ。）

この数え方の規則は $\lambda=1,\mu=2$ だけを使う。

### 20.4 結果

証明書つきの結論（`lp/level7/lam_lp.py`。厳密計算は補助エージェントの書いた `lp/modular/hplp.py` を使い、非可解の証明書は `check_lam.py` で `Fraction` だけを使って検算し直した）:

| 条件 | 結論 |
|---|---|
| 下界だけ | $a\le28$ は不可能（§19 の結論の別証明にあたる） |
| $a=30$ | $A_7\ge1916440$ が必要。$U_7=14058$ と矛盾 |
| $a=32$、$A_7\le U_7$ | $A_8\ge554516$ が必要。$U_8=148995$ と矛盾 |
| $a=34,\dots,42$ | $U_7,U_8$ を入れても可解 |

$$\boxed{a\ge34}\qquad(\text{計算機援用。Lean 未検証}).$$

$a=30$ の非可解の証明書は不等式 8 本（$B_2,\dots,B_6$ の下界、$A_9\ge0$、$A_{10}\ge0$、$A_7\le U_7$）と等式 8 本の一次結合で、15 次元空間の上の一次関係式 1 本に相当する。$a=32$ も同じ形（$B_2,\dots,B_5$、$A_9,A_{10}\ge0$、$A_7\le U_7$、$A_8\le U_8$）。余裕は $a=30$ で約 136 倍、$a=32$ で約 3.7 倍。

**$a\ge34$ で分かること.** $\Lambda$ に短いベクトルが無いと仮定すると非可解になる。

| $a$ | 32 | 34 | 36 | 38 | 40 | 42 |
|---|---|---|---|---|---|---|
| $\min\Lambda\le$ | 16 | 18 | 20 | 24 | 24 | 26 |

ノルム 20 以下のベクトルは $K$ のものなので、$a=34$ なら $K$ にノルム 18 以下、$a=36$ なら 20 以下のベクトルがある。$a=34$ のとき、$A_8=A_9=0$ なら $A_7\ge897$、$A_7=A_9=0$ なら $A_8\ge5257$、$A_7=A_8=0$ なら $A_9\ge49756$。逆に $a$ が大きいと短いベクトルは少ない。$A_7=0$ のとき $a=42$ では $A_8\le1618$、$A_9\le6793$。

### 20.5 4 尖点の線形計画（補助エージェント）との関係

補助エージェントは $\theta_K\in M_{22}(\Gamma_0(63))$（172 次元）を未知数とし、尖点 $\infty$、$0$ と Atkin–Lehner 型の 2 つの尖点での展開（$K^*$、$K^*\cap K/7$、$K+7K^*$ のテータ級数）の係数の符号条件を課す線形計画を厳密計算で解いた（`lp/modular/`）。結果は $a\le28$ が非可解、$a\ge30$ が可解で、$a=30$ のとき $A_7\ge1074112$。§20 の $\Lambda$ による結論と矛盾せず、$a=30$ の排除は $U_7$ と合わせればこちらからも出る。この線形計画は「$\sum_nC_9[9n]q^n=\theta_\Lambda$ が 15 次元の空間に入る」という等式を使っていないので、§20.2 の小さな線形計画より弱い場合がある。

**両方を合わせた線形計画の結果.** $\theta_K$（172 次元）と $\theta_\Lambda$（15 次元）を同時に未知数とし、$\sum_n C_9[9n]q^n=\theta_\Lambda$ などの連結等式を入れた線形計画（187 変数、等式の階数 78、不等式 3052 本）を厳密計算で解いた（`lp/modular/hybrid.py`、結果は `lp/modular/results/summary_hybrid.txt`）。連結等式は 18 個の具体的な格子で照合してある。

- $a=30$: 非可解（$U_7$ を使う。Farkas の証明書つき）。
- $a=32,\dots,42$: 可解。$A_7,\dots,A_{10}$ の最小値は §20.2 の 15 次元の線形計画と一致した（$a=32$ で $A_7\ge674.41$、$A_7\le U_7$ のもとで $A_8\ge554516.47$）。
- 得られた 267 個の最適値は、単体法の実装とは独立な検査プログラム（`verify_h.py`、主解と双対の乗数の両方を `Fraction` で検査）で全部確かめた。

つまり 4 尖点の情報を足しても、§20.4 より先（$a=34$ の排除など）には進まない。

### 20.6 検証の範囲と限界

- **依存している定理.** 偶格子のテータ級数の保型性（レベルと指標）、$\dim M_{22}(\Gamma_0(7))=15$、$E_4,E_6$ の保型性。これらは Lean では形式化していない。
- **計算.** 証明書は有理数の厳密計算で検査した。ノルム 16 の配置の列挙（5 種類）と個数の上界は Python の全探索で、独立な実装による再検査はしていない。数え上げの規則そのものは、実在するグラフ srg(243,22,1,2) で埋め込みを実際に数えて上界と比べた（`validate_count.py`、`validate_small.py`）。ノルム 16 の 5 つの型と複葉面配置は、このグラフには 1 つも埋め込まれない（上界と矛盾しないが、弱い検査である）。個数が 0 でない小さな配置（長さ 3, 4 の道、4 角形、6 角形）では、実際の個数は上界以下で、4 角形では等号だった。
- **Lean 化.** $a=30$ の排除は §21 で Lean 化した。保型形式の一般論も Gauss 和も使わず、Poisson 和公式を 2 回使う恒等式だけで済んだ。$a=32$ の排除はこの恒等式だけでは出ない。Gauss 和を使うひねった Poisson 和公式と、ノルム 14・16 のベクトルの個数の上界の Lean 化が要る（§21.6）。未着手である。
- **限界.** $a\ge34$ では線形計画が要求する短いベクトルの個数が数百から数万と小さく、§20.3 のような粗い上界では足りない。$a=34$ を消すには、たとえば複葉面配置が 448 個以下、ノルム 16 の配置がほぼ無い、といった精度の評価が必要になる。存在・非存在は決まっていない。

## 21. Poisson 和公式を 2 回使う恒等式: $a\ge32$（Lean）

§20 の $a=30$ の排除を、保型形式の定理に頼らない形に直して Lean で検証した。結論は

$$\boxed{a\ge32}\qquad(\text{Lean で検証済み: } \texttt{Conway99T.thirtytwo\_le\_rankSeven}).$$

$a=32$ の排除（§20.4）は Lean では検証していない。存在・非存在は決まっていない。

### 21.1 恒等式

$L$ を階数 44 の偶格子で、$L^*$ の上で $7|y|^2\in2\mathbb Z$ とする（$\Lambda$ がこれを満たす。§20.1）。$g$ を「多項式 $\times$ Gauss 関数」とする。

1. $x\in L$ では $|x|^2\in2\mathbb Z$ なので、$e^{i\pi|x|^2/7}g(x)$ の和は、複素 Gauss 関数 $e^{-\pi(\alpha-i/7)|x|^2}$ を含む関数の和である。これに Poisson 和公式を使うと $L^*$ の上の和になる。
2. $L^*$ の上では $e^{-7\pi i|y|^2}=1$ なので、この因子を掛けても和は変わらない。掛けたあとの関数にもう一度 Poisson 和公式を使うと $L$ の上の和に戻る。

2 回の Fourier 変換をまとめると、$\det L$ も Gauss 和も現れない恒等式になる。

$$\sum_{x\in L}e^{i\pi|x|^2/7}\,g(x) \;=\; -\sum_{x\in L}e^{-i\pi|x|^2/7}\,(Wg)(x),\qquad (Wg)(x)=7^{-22}\,\hat g(x/7).$$

$g(x)=p(\pi|x|^2)\,e^{-\pi|x|^2/7}$ のとき $Wg$ も同じ形で、多項式は $p\mapsto(\texttt{dualPoly}\ 22\ (1/7)\ p)(X/49)$ に移る（`wPoly`）。$W$ は対合で、固有関数は $L^{(21)}_j(2X/7)$（固有値 $(-1)^j$）。実部と虚部に分けると、任意の多項式 $p$ に対して

$$\sum_{x\in L}\cos\!\bigl(\tfrac X7\bigr)\,(p+Wp)(X)\,e^{-X/7}=0,\qquad \sum_{x\in L}\sin\!\bigl(\tfrac X7\bigr)\,(p-Wp)(X)\,e^{-X/7}=0\qquad(X=\pi|x|^2).$$

$X=2\pi n$ では $\cos(X/7)=\cos(2\pi n/7)$ なので、これは $\theta_L$ の係数 $A_n$ を $n \bmod 7$ でひねった一次関係式で、保型形式の言葉では $\Gamma_0(7)$ の $\infty$ 以外の変換に相当する。恒等式は格子 $A_6^6\oplus E_8$ で 100 桁以上の精度で数値的に確かめた（`lp/level7/twostep_check.py`）。

### 21.2 線形計画限界

多項式 $p_0,p_c,p_s$ に対して

$$F(X) := p_0(X)+\cos\!\bigl(\tfrac X7\bigr)(p_c+Wp_c)(X)+\sin\!\bigl(\tfrac X7\bigr)(p_s-Wp_s)(X)$$

とおく（`twoF`）。普通の Poisson 和公式を $p_0(\pi|x|^2)e^{-\pi|x|^2/7}$ に使い、§21.1 の 2 本を足すと

$$\sum_{x\in L}F(\pi|x|^2)\,e^{-\pi|x|^2/7}=\frac{7^{22}}{\sqrt{\det L}}\sum_{y\in L^*}q_0(\pi|y|^2)\,e^{-7\pi|y|^2},\qquad q_0=\texttt{dualPoly}\ 22\ (1/7)\ p_0 .$$

$\min L\ge14$、ノルム 14 のベクトルが $U$ 個以下、$F(14\pi)\le M$、$F(2\pi n)\le0$（$n\ge8$）、$q_0(2\pi l/7)\ge0$（$l\ge1$）なら、$0\notin S\subset L^*$ の有限集合 $S$ に対して

$$7^{22}\Bigl(q_0(0)+\sum_{y\in S}q_0(\pi|y|^2)e^{-7\pi|y|^2}\Bigr)\le\sqrt{\det L}\,\bigl(F(0)+U\,M\,e^{-2\pi}\bigr)$$

（`Conway99LP.twostep_lp_bound`）。§19 との違いは 3 点ある。ひねった項があること、符号条件が整数点 $X=2\pi n$ だけでよいこと、$q_0(0)$ が負でもよいこと（実際に証明書では負）。

### 21.3 適用

- $L=\Lambda$（§20.1）。偶格子、$\min\ge14$、$\sqrt{\det\Lambda}=7^{a/2}$、$\Lambda^*$ のノルムは $\tfrac27\mathbb Z$、ノルム 22 未満のベクトルは $K$ のもの。
- ノルム 14 のベクトルは $\binom{99}3=156849$ 個以下。定理 4 の複葉面配置 $x=\mathbf 1_{S_+}-\mathbf 1_{S_-}$ は、$S_-$ の最小の頂点に隣接しない $S_+$ の 3 点で決まるので、$x$ から 3 点集合への単射がある。§20.3 の $U_7=14058$ より粗いが、$a=30$ にはこれで足りる。
- $S$: $z\in\{0,\pm1\}^{99}$ で台が 5 以下（台 5 は符号が混ざったもの）かつ $3\mid\sum z$ のものの $Pz$。$|Pz|^2=\mathrm{qf}(z)/63$、$3\mid\sum z\iff18\mid\mathrm{qf}(z)$。個数は §19.2 の表（Lean で検証済み）のうち $18\mid\mathrm{qf}$ の行で、$l=\mathrm{qf}/18=2,\dots,12$ に対して 462, 24948, 1398474, 18001368, 86270184, 208016424, 263109924, 129682476, 28615356, 2910600, 110880。

### 21.4 証明書

$p_0,p_c,p_s$ は次数 23 の多項式で、$u=X/7$ の整数係数（共通分母 $D_0$ は 61 桁）で表した（`TwoStepCert30a.lean`、約 14 KB）。探索は多倍長の線形計画（`lp/level7/twostep_cert.py`、`twostep_cert2.py`）で、符号条件に約 1% の相対余裕を持たせた解を有理数に丸めた。整数での検査は `cert_data.py`（Python）と Lean の両方で行った。

- $F(2\pi n)\le0$、$8\le n\le29$: $3.141592653<\pi<3.141592654$ と、$\cos,\sin(2\pi k/7)$ を 10 桁で挟む箱（`TrigSeven.lean`。3 次方程式 $8c^3+4c^2-4c-1=0$ から証明）の 4 隅で、Taylor シフトによる区間評価。
- $F(2\pi n)\le0$、$n\ge30$: $n \bmod 7$ ごと、箱の隅ごとに、多項式 $10^{10}a_0+c\,b_c+s\,b_s$ が半直線 $u\ge1723/64$ で 0 以下であることの Taylor シフト証明書（合計 1344 区間）。
- $q_0(2\pi l/7)\ge0$（$l\ge1$）: 半直線 $z\ge402/64$ の証明書（11 区間）。
- 値: $1.8674427\times10^{-3}\le e^{-2\pi}\le1.8674428\times10^{-3}$ を使った整数の不等式（`key30`）。両辺の比は 1.125。

$a=30$ なら $\sqrt{\det\Lambda}=7^{15}$ で不等式が破れる。$a$ は偶数で $a\ge30$（§19）だから $a\ge32$。

途中で見つけて直した誤りを記録しておく。最初の丸めた解は、$n\equiv5\pmod 7$ の半直線の上で $t=7u/(2\pi)\approx76.55$ 付近に符号の反転があり、整数での検査に通らなかった。線形計画の制約点の間隔が粗かったためで、間隔を詰めて解き直した。Python の検査が通ってから Lean のデータを生成している。

### 21.5 Lean のファイル

すべて `lean/` にあり、`bash build_tauceti.sh` で順にコンパイルできる。公理は `propext, Classical.choice, Quot.sound` だけ、`sorry` と `native_decide` は無い。

| ファイル | 内容 |
|---|---|
| `TwoStep1–4.lean` | §21.1 の恒等式（`gaussian_two_step`、`two_step_poly`、`tsum_cos_eq_zero`、`tsum_sin_eq_zero`）と §21.2 の限界（`twostep_lp_bound`）。一般の階数 44 の格子に対する定理 |
| `TcLambda1–2.lean` | $\Lambda$ の構成と性質（`exists_overlattice`）: 偶、$\min\ge14$、共体積 $\sqrt{7^a}$、$\Lambda^*$ のレベル、双対ベクトル $Pz$ |
| `Biplane4.lean` | ノルム 14 のベクトルは $\binom{99}3$ 個以下（`card_norm_fourteen_le`） |
| `TwoStepCert1.lean`、`TrigSeven.lean` | 整数係数リストによる検査器の補題、$\cos,\sin(2\pi k/7)$、$e^{-2\pi}$、$\pi$ の数値評価 |
| `TwoStepCert30a.lean`、`TwoStepCert30.lean` | 証明書のデータと検査（`cert_neg`、`cert_q`、`cert_M`、`cert_value`） |
| `TcTwoStepFinal.lean`、`TcTwoStepFinal32.lean` | 組み立て。`thirtytwo_le_rankSeven`、グラフ版の要約 `rankSeven_mem_range''`（$a$ は偶数、$32\le a\le42$、$\det K=9\cdot7^a$） |

`TwoStep1–4`、`TcLambda1–2`、`Biplane4`、`TwoStepCert1`、`TrigSeven`、`TcTwoStepFinal` は補助エージェントが書き、私が主張文を読んで再コンパイルした。最後に `build_tauceti.sh` で全 81 ファイルを最初から順にコンパイルし直し、エラーが無いこと、`#print axioms` の 291 行に標準の 3 公理以外が現れないことを確かめた（`lean/full_rebuild.log`）。証明書のファイルと最終ファイルは私が書いた。人による査読は受けていない。

### 21.6 $a=32$ について（未検証）と、この方法の限界

**§21.1 の恒等式だけでは $a=32$ は消えない.** $\Lambda^*$ の側のひねり $e^{i\pi|y|^2}$ や、7 を 14 に替えた恒等式を足した打ち切り線形計画（`lp/level7/twostep.py`、厳密な証明書ではない）を試した。

- 最初は「$U_7,U_8$（§20.3）を使えば $a=32$ も非可解」という結果が出た。これは**打ち切りによる見かけの結果だった。** 双対側の符号条件を $l\le30$ までしか課していなかったためで、$l\le300$（格子側は $n\le200$〜$400$）まで課すと、次数 20〜30 の範囲で試験関数は存在しない（`thr32b.log`、`thr32c.log`）。
- 理由も説明がつく。§21.1 の恒等式は保型変換 $ST^7S$ に対応し、$T$ と合わせても $\Gamma_0(7)$ の中で無限指数の部分群しか生成しない（$\begin{pmatrix}1&1\0&1\end{pmatrix}$ と $\begin{pmatrix}1&0\7&1\end{pmatrix}$ の生成する群は自由群）。$\Lambda^*$ 側のひねりは $T$ と Poisson 和公式から出るので新しい情報を持たない。つまりこの方法は $M_{22}(\Gamma_0(7))$ の 15 次元より大きな空間で線形計画をしていることになり、余裕の大きい $a=30$（§20.4 で約 136 倍）には足りるが、$a=32$（約 3.7 倍）には足りない。

**$a=32$ を Lean 化するのに要るもの.**

1. $\Gamma_0(7)$ の残りの生成元に対応する恒等式。$k\in\mathbb F_7^\times$ に対して
$$\sum_{y\in\Lambda^*}e\bigl(k\,\tfrac{|y|^2}2\bigr)h(y) = -\sum_{y\in\Lambda^*}e\bigl(-k^{-1}\tfrac{|y|^2}2\bigr)\hat h(y)$$
（$k^{-1}$ は法 7 の逆元）。証明は剰余類ごとの Poisson 和公式と、判別形式の Gauss 和 $\sum_{c\in\Lambda^*/\Lambda}e(k\,q(c))=-7^{a/2}$（Milgram の公式と非分裂型であること）による。こちらは Gauss 和が要る。この式は格子 $A_6^6\oplus E_8$（Gauss 和は同じ $-7^{3}$）と Gauss 関数 $h$ で数値的に照合した（`lp/level7/twist_check.py`、相対誤差 $10^{-76}$ 以下。$-k^{-1}$ を $+k^{-1}$ に替えると合わない）。Lean 化はしていない。
2. 個数の上界。厳密な線形計画（§20.2）で調べると、$a=32$ のとき $A_7\le14058$ なら $A_8\ge554516$、$A_7\le22407$ なら $A_8\ge401331$、$A_7\le40000$ なら $A_8\ge78539$ が必要で、$A_7\le156849$ では $A_8=0$ でも可解になる。したがって §21.3 の $\binom{99}3$ では足りず、$U_7\le22407$（配置 1 つが直線 7 本を持つことを使えば出る）と $U_8\lesssim4\times10^5$ の両方が要る。$U_8$ にはノルム 16 の配置（§20.3 の 5 種類）の分類か、それに代わる数え上げの Lean 化が要り、ここが一番重い。
3. 上の恒等式を全部使った試験関数の証明書（剰余類ごとの符号条件つき）。

Lean 化はどれも未着手である。

**3 についての補助エージェントの報告（Lean 未検証）.** 私はエージェントの検査プログラムを再実行して同じ結果（VERIFIED、比 1.0511）を得たが、検査プログラムの中身は読んで確かめていない。 $n \bmod 7$ の剰余類ごとに別の多項式 $p_c$ を使う族（7 類の族）で、$a=32$ の証明書が次数 15 で見つかった（`lp/level7/testfn/cert_T32_7class_d15.json`、$U_7=14058$、$U_8=148995$、値の不等式の両辺の比は 1.05）。符号条件は $n\le72$、$l\le6$ を点ごとに、その先を半直線の上で、エージェント自身の検査プログラム（`check_cert.py`、有理数と区間演算）で確かめたという。係数には $2\cos(2\pi j/7)$ が入る。有理数だけの族（剰余類を $0$、平方剰余、非剰余の 3 つにまとめる）では次数 53 が要り、余裕は 0.3% しかない。7 類の族の線形計画の最適値は次数 27 以上で §20.2 の保型形式の線形計画の値（$a=32$ で $A_8\ge554516.47$、$a=30$ で $A_7\ge1916435.22$）に一致したとのことで、これは両方の計算の整合性の検査になっている。恒等式は階数 4, 8, 12 の実際の格子 6 個で 60 桁まで数値照合されているが、証明はされていない。

**$a\ge34$.** §20.4 と §20.5 のとおり、$\Gamma_0(7)$ の保型性を全部使っても、短いベクトルが少数あることしか出ない。存在・非存在は決まっていない。

## 22. 7 以外の法と、符号の線形計画（否定的な結果）

「法 7 以外では何が言えるか」「符号の重み分布に MacWilliams 恒等式を使う線形計画（Delsarte の線形計画）で制約が出るか」を調べた。結論は次のとおり。

- 法 2・法 3 の符号では、Hamming 重みの線形計画から矛盾は出ない。最小距離をこれ以上どう証明しても出ない（§22.3）。
- 法 7 の符号では、同じ線形計画が出せるのは最大でも $a\ge32$ で、(R7″) を超えない。現在証明できる最小距離では $a\ge14$ にとどまる（§22.4）。

この節の線形計画の可解・不可解はすべて有理数の厳密計算で確認した（`lp/modular/hplp.py` の厳密検証。可解なら厳密な頂点、不可解なら厳密な Farkas 乗数）。最小距離の下界は私の手計算で、Lean では検証していない。

### 22.1 効く素数

法 $p$ で固有空間の分解が崩れるのは、$p$ が固有値の差 $14-3=11$、$14-(-4)=18$、$3-(-4)=7$ のどれかを割るとき、つまり $p\in\{2,3,7,11\}$ だけである。

| $p$ | 潰れる固有値 | 結果 |
|---|---|---|
| 7 | $3$ と $-4$（重複度 54 と 44） | 貼り合わせ $(\mathbb Z/7)^a$。$a$ は決まらない |
| 3 | $14$ と $-4$ | 相手の重複度が 1 なので貼り合わせは $\mathbb Z/9$ に固定 |
| 11 | $14$ と $3$ | 同じ理由で $\mathbb Z/11$ に固定 |
| 2 | $14$ と $-4$ | 指数 $[\mathbb Z^{99}:K\oplus K''\oplus\mathbb Z\mathbf 1]=99\cdot 7^a$ が奇数なので貼り合わせは無い |

素数べきは新しい情報を持たない（判別群の 7 部分は基本可換、§18.1）。3 と 11 の部分は Milgram の公式を通して「$a$ は偶数、非分裂型」を与え（§4）、3 の部分は拡大格子 $\Lambda$ を与える（§20）。$\mathbb Z/11$ には等方的な部分群が無いので $K''$ のレベルは 77 のままで、$K''$ の線形計画は弱い（§19.7）。

### 22.2 符号

長さはすべて 99。

| 法 | 符号 $C$ | $\dim C$ | $C^\perp$ | $\dim C^\perp$ | 備考 |
|---|---|---|---|---|---|
| 2 | $\operatorname{Im}A=\operatorname{Ker}(A+I)$ | 54 | $\operatorname{Ker}A$ | 45 | $A^2\equiv A$ なので $\mathbb F_2^{99}=C\oplus C^\perp$。$C$ の重みは偶数、$\mathbf 1\in C^\perp$ |
| 3 | $\operatorname{Ker}A$ | 54 | $\operatorname{Im}A$ | 45 | $A(A+I)\equiv 2J$。$\mathbf 1\in C^\perp$、$C\cap C^\perp=0$ |
| 7 | $\operatorname{Im}M$、$M=A-3I+3J$ | $a$ | $\operatorname{Ker}M$ | $99-a$ | $M^2=7(3I-A+137J)\equiv0$ なので $C\subseteq C^\perp$（自己直交） |

確実に存在する語と、そこから決まる最小距離の上限:

- 法 2: $C$ に $A$ の行（重み 14）、$C^\perp$ に閉近傍 $N[u]$（重み 15）。したがって $d(C)\le14$、$d(C^\perp)\le15$。
- 法 3: $C$ に $\mathbf 1_{N[u]}-\mathbf 1_{N[v]}$（$u\sim v$ で重み 24）、$C^\perp$ に $A$ の行（重み 14）。したがって $d(C)\le24$、$d(C^\perp)\le14$。
- 法 7: $C$ に $M$ の行の差（重み 26）。$C\subseteq C^\perp$ なので $d(C)\le26$、$d(C^\perp)\le26$。

最小距離の下界（手計算）。台を $S$、$w=|S|$、$S$ 内の辺数を $e$、頂点 $v$ の $S$ 内の隣接点の数を $d_S(v)$ とする。どの符号でも「$S$ の外の頂点は $d_S(v)\ne1$」が成り立ち、2 点の共通隣接点の数（隣接なら 1、非隣接なら 2）を数えると $2w(w-1)\ge14w$、つまり $w\ge8$ が出る。場合ごとの補正を入れると

$$d(C)\ge8,\ d(C^\perp)\ge8\ (\text{法 }2),\qquad d(C)\ge9,\ d(C^\perp)\ge7\ (\text{法 }3),\qquad d(C)\ge8,\ d(C^\perp)\ge7\ (\text{法 }7).$$

（法 3 の 9 は、$w=8$ だと $S$ のどの 2 点も符号が逆でなければならず 3 点で矛盾することから。7 は $(A+I)y=c\mathbf 1$、$c\ne0$ のとき $S$ の閉近傍が全頂点を覆うので $15w\ge99$ となることから。法 7 も同様。）

### 22.3 法 2 と法 3: 矛盾は出ない

未知数は $C$ の重み分布 $A_i$。条件は $\sum_iA_i=q^k$、$C^\perp$ の重み分布 $B_j=q^{-k}\sum_iA_iK_j(i)\ge0$（$K_j$ は Krawtchouk 多項式）、最小距離未満の $A_i,B_j$ が 0、確実に存在する語の個数の下界（生成元 1 個と 2 個の和。双対距離が 7 以上なので互いに異なる）。

| 法 | 仮定した $(d(C),d(C^\perp))$ | 結果 |
|---|---|---|
| 2 | $(8,8)$（証明済みの下界） | 可解 |
| 2 | $(14,15)$（§22.2 の上限） | 可解 |
| 3 | $(9,7)$（証明済みの下界） | 可解 |
| 3 | $(24,14)$（§22.2 の上限） | 可解 |

最小距離を大きく仮定するほど条件は厳しくなるので、上限の組で可解なら、それ以下のどの組でも可解である。つまり、最小距離についてこの先何を証明しても、Hamming 重みの線形計画からは法 2・法 3 で矛盾が出ない。参考として、法 2 で双対側の条件を外したときにこの線形計画が許す最大の最小距離は 20（22 で不可解）で、14 はそのかなり内側にある。

調べたのは Hamming 重みの線形計画だけである。完全重み分布（法 3 で成分 $0,1,2$ の個数を別々に数えるもの）や、$C\oplus C^\perp$ という分解を使う条件は試していない。

### 22.4 法 7: 最大でも $a\ge32$

$C\subseteq C^\perp$ から来る条件 $B_j\ge A_j$ を加えて同じ線形計画を解いた。$d(C^\perp)\ge d'$、$d(C)\ge\max(d',8)$ を仮定したとき、可解になる偶数 $a$ は次のとおり（$10\le a\le34$ の範囲で調べた。$d'=26$ は $a=36,\dots,42$ も可解）。

| 仮定 $d'$ | 可解な $a$ |
|---|---|
| 7, 8（証明済み） | $a\ge14$ |
| 10 | $a\ge18$ |
| 14 | $a\ge20$ |
| 18 | $a\ge24$ |
| 22 | $a\ge28$ |
| 26（§22.2 の上限） | $a\ge32$ |

証明済みの最小距離で得られるのは $a\ge14$ で、(R7″) の $a\ge32$ よりずっと弱い。$\operatorname{Ker}M$ の最小 Hamming 重みを上限の 26 まで証明できたとしても $a\ge32$ にしかならず、Lean で検証済みの範囲を超えない。$a\in\{34,\dots,42\}$ はこの方法では原理的に排除できない。

格子の線形計画のほうが強い理由は、条件の種類の違いにある。格子側は「ノルム 14 未満のベクトルが無い」（成分の大きさも数える）と判別形式の Gauss 和を使うが、Hamming 重みは成分が 0 かどうかしか見ない。

### 22.5 ファイル

| ファイル | 内容 |
|---|---|
| `lp/codes/code_lp.py` | 線形計画の本体。`code_lp.py q d dp [--a A] [--nolb] [--obj A14,B15]` |
| `lp/codes/frontier7.py`, `frontier7.json` | §22.4 の表 |

## 23. ノルム 16 のベクトルは高々 6930 個（Lean）

§20.3 では、ノルム 16 の $(-4)$-整数固有ベクトルの個数を計算機で $U_8=148995$ と押さえていた。これを型の分類を使わない手の証明に置き換え、Lean で検証した。

$$\#\{x\in\mathbb Z^{99}: Ax=-4x,\ x\cdot x=16\}\ \le\ \frac{99\cdot560}{8}=6930 .$$

（$x$ と $-x$ は別々に数えている。）証明は補助エージェントが書き、私が `Norm16.lean` を消してから再コンパイルして、エラー・警告が無いこと、`sorry` と `native_decide` が無いこと、`#print axioms` が `propext, Classical.choice, Quot.sound` だけであること、最終定理の主張文が既存の `card_norm_fourteen_le` と同じ形であることを確認した。証明の各行を私が読んだわけではない。

```lean
theorem Conway99.card_norm_sixteen_le (hA : IsTarget A) (hcard : Fintype.card V = 99)
    (T : Finset (V → ℤ)) (hT : ∀ x ∈ T, A *ᵥ x = (-4 : ℤ) • x ∧ x ⬝ᵥ x = 16) :
    T.card ≤ 6930
```

### 23.1 証明の骨子

$x=\mathbf 1_P-\mathbf 1_N$、$|P|=|N|=8$、$P$ と $N$ は独立で、各頂点は反対側にちょうど 4 個の隣接点を持つ（§20.3 の構造。今回 Lean に入れた: `Conway99e.str`, `norm_eq_sixteen_structure`）。

**剛性.** $t\in N$ と、$t$ の $P$ 内の隣接点 4 個の集合 $S$ を決めると、$x$ は一意に決まる（`Conway99e.eq_of_root`）。$x\ne x'$ が同じ $(t,S)$ を持つとして矛盾を導く。

1. $W$ を「$t$ 以外で $S$ に隣接点を 2 個以上持つ頂点」の集合とする。そういう頂点は $S$ の 2 点の（$t$ でないほうの）共通隣接点なので $|W|\le\binom42=6$（`card_Wset_le`）。
2. $S$ から $N\setminus\{t\}$ の 7 点へは辺が 12 本出ていて、各点が受けるのは 2 本以下なので、$|W\cap N|\ge5$（`five_le`）。$x'$ でも同じなので、$F:=W\cap N\cap N'$ は $|F|\ge5+5-6=4$。
3. $N\cap P'$ は空（`no_clash`）。そこに頂点があると、$N'$ 内の隣接点 4 個が $N'\setminus(\{t\}\cup F)$ の高々 3 点に入らなければならない。
4. したがって $x\cdot x'\ge1+4+|F|\ge9$。一方 $x-x'$ は 0 でない固有ベクトルなのでノルム $32-2x\cdot x'\ge14$、つまり $x\cdot x'\le9$（`dot_le_nine`）。よって $x\cdot x'=9$ で、$y=x-x'$ はノルム 14。
5. $\mu\in F$ は $P\setminus S$ に隣接点を 2 個 $a\ne b$ 持ち、$y_a=y_b=1$。ノルム 14 のベクトルの性質（正側の 2 点の共通隣接点は負側にある、`Conway99d.cn_minus_of_plus`）から $y_\mu=-1$ となるが、$y_\mu=0$ である。矛盾。

**数え上げ.** $t$ の隣接点 14 個は 7 本の互いに素な辺をなすので、その中の独立な 4 点集合は高々 $14\cdot12\cdot10\cdot8/24=560$ 個（`card_indep_four_le`）。$(x,\ t\in N)\mapsto(t,S)$ が単射なので $8\cdot\#x\le99\cdot560$。

証明の全文は `lp/level7/norm16_proof.md`（英語）にある。`lp/level7/norm16_check.py` は組合せ的な段（1〜3 と 560）を抽象的な配置の上で全数確認するもので、私も再実行して全段が通ることを確かめた（約 2 分）。格子を使う段（4 と 5）は Lean だけが根拠である。

### 23.2 線形計画への影響

§20 の厳密な線形計画（`lp/level7/lam_lp.py`、厳密な証明書つき）に $A_8\le6930$ を入れて解き直した。

| 条件 | 結論 |
|---|---|
| $a=32$、$A_8\le6930$ | $A_7\ge43903$ が必要 |
| $a=32$、$A_7\le22407$、$A_8\le6930$ | 不可解 |
| $a=32$、$A_7\le156849$、$A_8\le6930$ | 可解 |
| $a=34,\dots,42$、$A_7\le22407$、$A_8\le6930$ | 可解（$A_7=A_8=0$ も許される） |

したがって、$a=32$ を Lean で排除するのに必要なノルム 14 の個数の上界は、これまでの $U_7\le22407$ から $U_7\le43902$ に緩んだ。Lean で証明済みなのは $U_7\le\binom{99}3=156849$ で、あと 4 倍の改良が要る（配置 1 つが直線を 7 本持つことを使えば 7 倍になる）。残りの 2 つ（Gauss 和を使う恒等式と、それを使う証明書。§21.6 の 1 と 3）は変わらない。

$a\ge34$ については、ノルム 16 の上界をここまで強くしても何も出ない。

### 23.3 ファイル

| ファイル | 内容 |
|---|---|
| `lean/Norm16.lean` | 上の定理（847 行）。`bash build_tauceti.sh Norm16`。既定のビルド一覧に追加した |
| `lp/level7/norm16_proof.md` | 証明の全文と、各段に対応する Lean の定理名 |
| `lp/level7/norm16_check.py` | 組合せ的な段の全数確認 |
