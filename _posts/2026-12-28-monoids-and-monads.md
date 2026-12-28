---
layout: post
title: "모노이드와 모나드"
date: 2026-12-27
tags: ["범주론", "수학"]
---

모노이드<sub>monoid</sub>란 결합법칙을 만족하는 이항연산과 항등원을 갖춘 집합이다. 쉽게 말해, 역원의 존재를 요구하지 않는 군이다.

범주론은 집합의 일종의 일반화를 제공한다. 그 바탕에는 다음 관찰이 있다.

> $I$가 어떤 범주의 시작 대상<sub>initial object</sub>이라고 하자. 사상 $I \to X$는 집합론적인 의미에서 $X$의 원소처럼 행동한다.

실제로 $\mathbf{Set}$에서 함수 $1 \to X$는 $X$의 원소 하나를 고르는 것과 같다. 모노이드는 집합이므로, 집합의 일반화로부터 모노이드의 일반화를 얻을 수 있으리라 기대할 수 있다. 다음 정의는 그 준비 작업이다.

> **정의.** **모노이드 범주**<sub>monoidal category</sub>란 순서쌍 $(\mathcal{C}, \otimes, I, \alpha, \lambda, \rho)$로, $\otimes : \mathcal{C} \times \mathcal{C} \to \mathcal{C}$는 쌍함자<sub>bifunctor</sub>, $I$는 단위 대상<sub>unit object</sub>이며,
> 
> $$
> \alpha_{A,B,C} : (A \otimes B) \otimes C \xrightarrow{\ \sim\ } A \otimes (B \otimes C)\\\lambda_A : I \otimes A \xrightarrow{\ \sim\ } A\\\rho_A : A \otimes I \xrightarrow{\ \sim\ } A
> $$
> 
> 는 몇 가지 자연성 공리(즉, 오각형 및 삼각형 정합성 공리<sub>coherence axiom</sub>)를 만족하는 자연 동형사상<sub>natural isomorphism</sub>이다.[^Greek]

맥락상 $\alpha, \lambda, \rho$를 복원할 수 있을 때에는 흔히 이들을 생략한다.

> **정의.** 모노이드 범주 $(\mathcal{C}, \otimes, I)$에서의 **모노이드**란 곱셈과 단위
> 
> $$
> \mu : M \otimes M \to M, \qquad \eta : I \to M
> $$
> 
> 를 갖춘 대상 $M$으로, 다음 결합법칙과 단위법칙을 만족하는 것이다.
> 
> $$
> \mu \circ (\mu \otimes 1_M) = \mu \circ (1_M \otimes \mu), \qquad \mu \circ (\eta \otimes 1_M) = 1_M = \mu \circ (1_M \otimes \eta).
> $$

결합법칙은 다음 두 합성이 같다는 것을 말한다.

$$
\begin{array}{ccc}
M \otimes M & & M \\
\llap{\scriptstyle \mu\,}\Big\downarrow & & \Big\downarrow\rlap{\scriptstyle\, 1_M} \\
M & \otimes & M \\
& \llap{\scriptstyle \mu\,}\Big\downarrow & \\
& M &
\end{array}
\qquad\text{and}\qquad
\begin{array}{ccc}
M & & M \otimes M \\
\llap{\scriptstyle 1_M\,}\Big\downarrow & & \Big\downarrow\rlap{\scriptstyle\, \mu} \\
M & \otimes & M \\
& \Big\downarrow\rlap{\scriptstyle\, \mu} & \\
& M &
\end{array}
$$

$\eta$가 항등원을 나타낸다는 것은 앞서 본 관찰로부터 짐작할 수 있다. $\mu$가 원소 사이의 이항연산을 나타낸다는 것은 다음 도식으로 설명된다.

$$
\begin{CD}
I \\
@VV{s}V \\
I \otimes I \\
@VV{x \otimes y}V \\
M \otimes M \\
@VV{\mu}V \\
M
\end{CD} \qquad \text{where} \quad
x \cdot y = \mu \circ (x \otimes y) \circ s.
$$

여기서 $s$는 $\lambda, \rho$로부터 주어지는 표준 동형사상<sub>canonical isomorphism</sub>이다.

**예시 1.** $(\mathbf{Set}, \times, 1)$을 모노이드 범주로 보자. 이 범주에서의 모노이드가 통상적인 모노이드라는 것은 쉽게 확인할 수 있다.

**예시 2.** $(\mathbf{Ab}, \otimes, \mathbb{Z})$를 모노이드 범주로 보자. 여기서 $\otimes$는 텐서곱이다. 이 범주에서 $\mu : M \otimes M \to M$을 갖춘 모노이드 $M$을 생각하자. $M \otimes M$은 다음 관계를 만족하는 기호 $a \otimes b$들로 생성된다.

$$
a \otimes (b + b') = a \otimes b + a \otimes b', \quad (a + a') \otimes b = a \otimes b + a' \otimes b.
$$

$M$에서의 곱셈을 $a\cdot b := \mu(a \otimes b)$로 정의하자. 그러면

$$
\begin{align}
a \cdot (b + c) &= \mu\bigl(a \otimes (b + c)\bigr)\\ &= \mu(a \otimes b + a \otimes c) \\&= \mu(a \otimes b) + \mu(a \otimes c) \\&= a \cdot b + a \cdot c
\end{align}
$$

이다. 즉, 아벨 군 범주에서의 모노이드는 환이다.

**예시 3.** 자기함자<sub>endofunctor</sub> 범주 $([\mathcal{C}, \mathcal{C}], \circ, \mathrm{id})$를 생각하자. 이 범주에서의 모노이드 $(T, \mu, \eta)$는 다음으로 이루어진다.

- $T: \mathcal{C} \to \mathcal{C}$
- $\mu: T^2 \Rightarrow T$
- $\eta: \mathrm{id} \Rightarrow T$

이들은 다음을 만족한다.

$$
\mu_A \circ T\mu_A = \mu_A \circ \mu_{TA} \qquad \text{(associativity)} \\\\\mu_A \circ T\eta_A = \mathrm{id}_{TA} = \mu_A \circ \eta_{TA} \qquad \text{(unit laws)}
$$

즉, 자기함자 범주에서의 모노이드는 모나드<sub>monad</sub>이다.

---

[^Greek]: 그리스 문자는 다음과 같은 이유로 선택되었다. $\alpha$는 결합법칙(“A”ssociativity), $\lambda$는 좌단위법칙(“L”eft unit law), $\rho$는 우단위법칙(“R”ight unit law)에서 따왔다.
