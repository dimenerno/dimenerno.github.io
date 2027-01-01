---
layout: post
title: "Philosophy of Logic in Leibniz, “Primary Truths”"
date: 2026-12-29
lang: en
tags: ["Philosophy", "Logic"]
---

> Citations are from *Leibniz: Philosophical Essays* (trans. ed. Ariew & Garber).

*Primary Truths* is a work by Leibniz, dated around 1686. Although lesser known than his other works such as *Monadology* or *Discourse on Metaphysics*, it presents his philosophy in arguably more systematic form, and contains passages that are, I suggest, remarkable precursors of important ideas in modern logic and physics. This essay discusses the logic part. The physics part will be covered in a subsequent essay.

## Truth

Leibniz opens his essay with a discussion of truth.

> [All] truths are reduced to primary truths with the help of definitions, that is, through the resolution of notions.

Two clarifications are needed. 1) What is a primary truth? 2) What counts as a definition of a notion?

First, Leibniz writes that primary truths are what can be included under the name “identity.” Among the examples he gives are: “A is A,” “A is not not-A,” “if it is true that A is B, then it is false that A is not B or that A is not-B,” “nothing is greater than itself.” One plausible rendering, using a mix of second-order logic and abuse of notation, is:

1. $A = A$
2. $A \neq \lnot A$
3. $(A = B) \to \lnot(A \neq B)$
4. $(A = B) \to \lnot(A = \lnot B)$
5. $\not\exists X (X > X)$

This should strike modern readers as odd, since aside from (1), none of his examples is a proper identity relation. A charitable reading is needed here. Let us thus understand primary truths as **logical truths**, with the possible inclusion of order, modality, tense, etc. as logic.[^log]

Second, what counts as a definition? Leibniz does not give an explicit account, but I think the following interpretation would be most charitable to making sense of Leibniz’s metaphysics.

Recall that a *language* $\mathcal{L}$ is a set of non-logical symbols, and an $\mathcal{L}$-*theory* $T$ is a set of sentences that are well-formed in $\mathcal{L}$. Each sentence of $T$ is called an *axiom*.

Call a formula $\psi(x)$ **intrinsic** if it is a Boolean combination of monadic predicates applied to $x$.[^int]  For each individual constant $c$ of $\mathcal{L}$, let the **definition** of $c$ be the conjunction of all intrinsic formulas of $c$ in $T$.

> **Example.** Consider $\mathcal{L} = \\{ P, Q, R, a, b \\}$ and a theory $T$ consisting of the following axioms:
> 
> 1. $P(a)$
> 2. $Q(a)$
> 3. $P(b)$
> 4. $\lnot Q(b)$
> 5. $R(a, b)$
> 
> The definitions of $a$ and $b$ are:
> 
> $$
> \begin{aligned}
> D_a(x) &: P(x) \land Q(x)\\
> D_b(x) &: P(x) \land \lnot Q(x)
> \end{aligned}
> $$

The restriction to intrinsic formulas is meant to capture the Leibnizian idea that the definition of a thing should state what that thing is *in itself*. In particular, $u \neq v$ is not part of the definition of $u$, even if it is an axiom of $T$.

With both clarifications made, we can define Leibnizian truth as follows.

> **Leibnizian Truth.** Let $\phi$ be a sentence whose individual constants are $a_1, \dots, a_n$. $\phi$ is **true** if $\phi$ is a consequence of primary truths and $D_{a_1}(a_1), \dots, D_{a_n}(a_n)$.

Leibnizian truth is thus more demanding than Tarskian truth. Leibnizian truth about several things must follow from their separate definitions, taken together.

## Identity of Indiscernibles

Say that two individual constants are **strongly indiscernible** if their definitions are equivalent, and **weakly indiscernible** if their definitions are jointly consistent. Note that strong indiscernibility implies weak indiscernibility.

> **Example.** Given
> 
> - $D_a(x) : P(x) \land Q(x)$
> - $D_b(x) : P(x) \land R(x)$
> - $D_c(x) : P(x) \land Q(x)$
> - $D_d(x) : P(x) \land \lnot Q(x)$
> 
>then $a, b$ are weakly indiscernible, $a, c$ are strongly indiscernible, and $a, d$ are discernible.

If $u, v$ are weakly indiscernible, then their definitions do not decide whether $u = v$. In such a case, there are two ways to remove this indeterminacy.

First, we could add $u = v$ as an axiom. However, in such a case there is *no point* in having two distinct symbols. We could simply replace all occurrences of $v$ in the theory with $u$, and erase $v$ from the language, to obtain a *reduced* theory. Hence from here on, we will *never* assert identity between two distinct individual constants, but instead commit ourselves to the same thing by reducing one of the symbols.[^witt]

Second, we could add $u \neq v$ as an axiom. Although this approach is logically viable, there is a metaphysical tension. We expect $u$ to be different from $v$ *in virtue of their definitions*. However, $D_u$ and $D_v$ by themselves do not deduce $u \neq v$, since they are jointly consistent. The upshot is that although a theory with indiscernible symbols could be made complete by adding axioms by fiat, such a theory is not complete in a stringent sense. What this means is explained in the next section.

## Completeness of Truth

Leibniz holds that if $\phi$ is true of individuals $a_1, \dots, a_n$, this truth should hold in virtue of the properties intrinsic to $a_1, \dots, a_n$, i.e., their definitions. Furthermore, all well-formed questions about individuals in the universe should possess a truth-value. The two tenets join in what I shall call **Leibnizian Completeness (LC)**:

> **Leibnizian Completeness.** For every quantifier-free sentence $\phi$ about individuals $a_1, \dots, a_n$, either $\phi$ or $\lnot \phi$ should be Leibnizian true (i.e. should follow from primary truths and $D_{a_1}(a_1), \dots, D_{a_n}(a_n)$).

That is, the definitions of individuals jointly should settle every question about them. Several remarks are in order:

**LC implies PII.** Let $u$ and $v$ be distinct constants. Since intrinsic formulas do not contain identity, $D_u(u)$ and $D_v(v)$ do not prove $u = v$. By LC, $u \neq v$ must then follow. But this is possible only if $D_u$ and $D_v$ are incompatible. Hence there is a monadic predicate that one satisfies and the other does not. This is a strong form of PII: distinct things differ *intrinsically*.

**LC implies the monadicity of relations.** If $R(u, v)$ is true, it must follow from what $u$ is and what $v$ is, each taken separately. Relational predicates must therefore be definable in monadic terms. Leibniz draws this very consequence in *Primary Truths*: “there is no purely extrinsic[^extr] denomination.”

**LC is stronger than PSR.** PSR does not restrict the range of reasons that may be relevant. It would be satisfied, for instance, if $u$ and $v$ differed only in their relations to a third thing. LC restricts relevant reasons to logical demonstrations from intrinsic definitions. It follows that *every truth about individuals is analytic*. Leibniz realizes this fact and writes,

> Therefore, the predicate or consequent is always in the subject or antecedent, and the nature of truth in general or the connection between the terms of a statement, consists in this very thing... [Truth] must be shown through the analysis of notions; a priori demonstration rests on this.[^pre-Kant]

Indeed, Leibniz employs this observation for a remarkable move. He uses it to *derive* PSR. In *Primary Truths*, PSR and PII are not taken as axioms, but as corollaries of a single principle, namely LC.

> Many things of great importance follow from these considerations… For the received axiom that *nothing is without reason, or there is no effect without a cause,* directly follows from these considerations… it also follows that, *in nature, there cannot be two individual things that differ in number alone.*

## Universe in each Individual

After drawing the conclusion that all truths are analytic, and therefore that the “perfect notion [i.e., its definition] of an individual substance contains all of its predicates, past, present, and future,” Leibniz further claims that every individual substance in fact contains in its perfect notion “the entire universe.”

> Every individual substance contains in its perfect notion the entire universe and everything that exists in it, past, present, and future. For there is no thing on which one cannot impose some true denomination from another thing, at very least a denomination of comparison and relation…
> Indeed, all individual created substances are different expressions of the same universe and different expressions of the same universal cause, namely God. But the expressions vary in perfection, just as different representations or drawings of the same town from different points of view do.

How should we understand this, almost Spinozian comment? Here is my interpretation.

Suppose that the entire universe is constituted of individual substances $a, b, c$. Let $P, Q, R$ be all the monadic predicates that appear in the definitions of $a, b, c$. Then it follows that LC requires that each of $D_a, D_b, D_c$ should contain each of $P, Q, R$ or its negation. For if we assume otherwise and say that $R$ is missing from $D_a$, then whether $R(a)$ is true is not decided in the sense required by LC. Thus, the universe amounts to a truth table like the following.

|       | P   | Q   | R   |
|-------|-----|-----|-----|
| **a** | T   | T   | F   |
| **b** | T   | F   | F   |
| **c** | F   | T   | T   |

The perfect notion of an individual substance $a$ is thus its row:

|       | P   | Q   | R   |
|-------|-----|-----|-----|
| **a** | T   | T   | F   |

However, it is crucial to understand that ***a row within a table* is substantially different from *a row taken in isolation.*** For in the latter case, it is impossible to understand what $P, Q, R$ mean. Indeed, since the names of predicates are arbitrary choices, nothing of substance would be lost if we simply erase them:

|       | ?   | ?   | ?   |
|-------|-----|-----|-----|
| **a** | T   | T   | F   |

All that remains is that $a$ has two of the three properties. Yet this is equally true of $c$. Taken in isolation, the row does not tell us *which* properties $a$ has, and so fails to distinguish $a$ from $c$.

However, once we have the rest of the table, even without the names, we can recover which property each column belongs to. For example, suppose that the names of properties have been erased in the original table.

|       | ?   | ?   | ?   |
|-------|-----|-----|-----|
| **a** | T   | T   | F   |
| **b** | T   | F   | F   |
| **c** | F   | T   | T   |

We can nevertheless recover what each column is by observing that:

- $R$ is the property that exactly one individual has.
- $Q$ is the property that two individuals have, one of which has $R$.
- $P$ is the property that two individuals have, neither of which has $R$.

What makes $P$ *that* property, as opposed to some other, is thus its distribution over *all* individuals. It follows that to grasp the perfect notion of $a$ is to grasp the entire universe. For the notion says that $a$ has $P$ and $Q$ but lacks $R$, yet to spell out what $P$, $Q$, and $R$ are is to describe how they are distributed over all the individuals.

We can now also make sense of Leibniz’s metaphor of the town. The rows are not independent fragments of the universe. Instead, each row presupposes the same table, and presents it from the “view” of one individual, just as different drawings present the same town from different points of view.

## The Will of God

The preceding section has shown that what makes an individual *that* individual is which predicates are true of it and which are not. In terms of the table, it is the individual’s row read *within* the table. This has interesting metaphysical implications. For instance, part of what makes Peter Peter is that he sins, and part of what makes Judas Judas is that he is damned. Thus Leibniz writes:

> Properly speaking, he did not decide that Peter sin or that Judas be damned, but only that Peter who would sin with certainty, though not with necessity, but freely, and Judas who would suffer damnation would attain existence rather than other possible things; that is, he decreed that the possible notion become actual.

It is therefore a mistake to say that Peter sins because God decreed that he sin, akin to saying that $\mathbb{N}$ satisfies induction because mathematicians decreed that it do so. What mathematicians can decide is whether to posit such a structure, one of whose defining characteristics is induction. Likewise, what God decrees is that the notion of Peter be made actual.[^nec]

Moreover, since that notion presupposes the entire table, God cannot actualize Peter in isolation. He chooses among whole tables, that is, among possible worlds. One could say that the will of God is *metalogical*: it does not settle what is true within a table, but which table is actual.

---

[^extr]: *Denomination* is a scholastic term for the application of a predicate to a thing. A denomination is *extrinsic* if the predicate applies in virtue of the thing’s relation to something else (e.g., “is seen”), and *intrinsic* if it applies in virtue of a quality inherent in the thing (e.g., “is wise”). Leibniz holds that all extrinsic denominations are grounded in intrinsic ones.

[^nec]: The analogy has a limit. Induction holds of $\mathbb{N}$ necessarily, whereas Leibniz insists that Peter sins with certainty but not with necessity. How a truth can be analytic and yet contingent is a notorious difficulty for Leibniz, which I set aside here.

[^pre-Kant]: By “a priori,” Leibniz here means provable through the analysis of notions, which is close to what Kant would call “analytic.”

[^witt]: This is a realization of what Wittgenstein puts forth in Tractatus: “Identity of object I express by identity of sign… difference of objects I express by difference of signs (5.53).” Thus identity relations are not *said* but *shown*.

[^log]: That is, $\phi$ is a primary truth if $\vDash \phi$, where $\vDash$ may express a logic that deviates from the standard first-order logic.

[^int]: Thus, an intrinsic formula mentions no individual other than $x$, and contains neither relations, nor quantifiers, nor the identity sign.