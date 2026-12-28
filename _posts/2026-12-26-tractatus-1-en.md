---
layout: post
title: "Tractatus, Propositions 1 and 2"
date: 2026-12-26
tags: ["Philosophy", "Logic"]
related:
lang: en
---

## States of Affairs and Facts

- State of affairs = a combination of objects
- Obtaining of a state of affairs = (atomic) fact   —collection of several states of affairs—>   (complex) fact

> **Example**
>
> If p is a state of affairs, then p either obtains (T) or does not obtain (F). These two cases are the two **truth-possibilities** of p (4.3), and only in the case p = T is there an (atomic) **fact**, namely the obtaining of p.
> 
> If p and q are two distinct states of affairs, then (p, q) has four truth-possibilities: (T, T), (T, F), (F, T), (F, F). Since states of affairs are independent of one another (2.061), all four cases are realizable. For instance, if (T, T) is realized, there is a (complex) fact consisting of the obtaining of p and q; if (F, F) is realized, there is no fact concerning p or q.

Q) Why is "a single state of affairs" = "a combination of *multiple* objects"?   
A) Because a meaningful statement states a relation between object*s*.

For example, consider the following sentences.

1. Leo XIV eats bread.
2. Leo XIV eats.
3. Leo XIV exists.

Sentence 1 states a relation between two complex objects (complexes), <Leo XIV> and <bread>. Sentence 2, on the other hand, seems to say something only about <Leo XIV>, but what it actually states is the following.

4. There exists some x such that Leo XIV eats x.

And Wittgenstein interprets 4 roughly as follows (5.52).

5. (Leo XIV eats bread) ∨ (Leo XIV eats an apple) ∨ (Leo XIV eats soap) ∨ … ∨ (Leo XIV eats plutonium)

Hence 2, too, is constituted as a combination of multiple objects.

## Objects

To understand how 3 is a combination of multiple objects, however, we need a more precise understanding of objects. Above, I called <Leo XIV> and <bread> complex objects (2.0201), because they are not simple (2.02). "x is Leo XIV" can be analyzed as "x is the Pope in 2026," and the words in this analysis can be analyzed further ("x is the Pope" iff "x is the head of the Catholic Church"). What lies at the end of this analysis are the genuine objects.

For example, suppose this world consists of three objects a, b, c. a, b, c belong to *logical space* (1.13), which determines the possibilities of objects (things) occurring in states of affairs (2.012). Say the logical space is as follows.

|       | a   | b   | c   |
|-------|-----|-----|-----|
| **a** | ╳   |     | ╳   |
| **b** |     | ╳   |     |
| **c** |     |     | ╳   |

The entries marked ╳ are impossible combinations of objects. That is, this logical space has five states of affairs: ab, ba, bc, ca, cb. Now suppose the obtaining of the states of affairs is given as follows.

|       | a   | b   | c   |
|-------|-----|-----|-----|
| **a** | ╳   | F   | ╳   |
| **b** | T   | ╳   | T   |
| **c** | T   | F   | ╳   |

There are three (atomic) facts in total: ba, bc, ca. And the world is determined by the fact that these are *all* the facts—that is, by the fact that ab and cb are not facts (1.11). In other words, the table above is a world (1).

But the names a, b, c in the table above are merely arbitrary signs. That is, whether we use (α, β, ɣ), (あ, い, う), (가, 나, 다), or even (c, a, b) instead of (a, b, c), the identity of the world is preserved (1.1).

|       | c   | a   | b   |
|-------|-----|-----|-----|
| **c** | ╳   | F   | ╳   |
| **a** | T   | ╳   | T   |
| **b** | T   | F   | ╳   |

Therefore, what makes an object *that* object is not some self-standing property of it but its *relational properties*—in short, its possibilities of combining with *other* objects (2.0122). We cannot think of any object apart from the possibility of its combining with other objects (2.0121). Hence there is no state of affairs consisting of a single object (cf. 3.221). Every state of affairs is essentially a combination of *multiple* objects.

> **Note: The Yoneda Lemma**
>
> Let $\mathcal{C}$ be a locally small category. For any $A \in \mathcal{C}$ and $F: \mathcal{C}^\mathrm{op} \to \mathbf{Set}$, the following holds naturally:
>
> $$
> [\mathcal{C}^\mathrm{op}, \mathbf{Set}](\hom(-, A), F) \cong F(A)
> $$
>
> In particular:
>
> $$
> A \cong B \iff \hom(-, A) \cong \hom(-, B)
> $$
>
> The meaning of the above is this: an object is characterized by its possibilities of combining with other objects.

### External and Internal Properties

In 2.01231, Wittgenstein says that in order to know an object, I need not know its external properties, but I must know all its internal properties. As I interpret it, the external properties of an object are the extension of the obtaining states of affairs among those in which the object occurs, while its internal properties are the possibilities of the states of affairs in which it can occur. (On this interpretation, possible/actual would have been a more apt choice of words than internal/external.)

For illustration, let us revisit the world from before.

|       | a   | b   | c   |
|-------|-----|-----|-----|
| **a** | ╳   | F   | ╳   |
| **b** | T   | ╳   | T   |
| **c** | T   | F   | ╳   |

Here the external and internal properties of a are as follows.

- External property: $\\{x: bx, cx \text{ are all the facts} \\}$
- Internal property: $\\{ x : xb, bx, cx \text{ are all the states of affairs} \\}$

External properties are contingent, but internal properties are essential to the object.

## Logical Form

### Interlude: Kant

(In this interlude, "object" carries not the Wittgensteinian sense but the classical sense of "that which is given from outside.")

- Hume's question: How can we know that every object obeys causality?
- Kant's answer: Because we do not cognize anything that fails to obey causality *as* an object. In other words, obeying causality is a *constitutive* condition of objects. That is, causality is **transcendental**.

> **Kantian Terminology**
> 
> - a priori: known independently of experience
> - transcendent: beyond experience
> - transcendental: prior to all experience (i.e., a priori) and making empirical cognition possible
> 
> In 6.13 and 6.421, Wittgenstein calls logic and ethics (= aesthetics?), respectively, transcendental. He seems to have had the Kantian usage in mind, though his usage does not coincide with it completely.

> **Transcendental Idealism**
>
> Do the transcendental conditions of objects belong to "the world in itself" (realism) or to the subject (idealism)? Kant's answer is the latter. Space and time are forms of sensibility, and the categories are forms of the understanding (transcendental idealism). But precisely for that reason, objects determined in space and time according to the categories are empirically real (empirical realism, A369).

Kant distinguishes the faculties of the mind into sensibility and understanding, and calls the study of the transcendental conditions of the former the transcendental aesthetic and that of the latter the transcendental logic.

- Transcendental aesthetic: the forms of pure intuition, i.e. space and time
- Transcendental logic: the pure concepts, i.e. the twelve categories

(Causality is one of the twelve categories. Note also that space and time here are not physical concepts but the structure in which experience in general appears. For a detailed explanation, [see this video](https://youtu.be/SR5Vm7sxTfA?si=wSaCG2YFUem9pht3&t=300).)

For instance, whenever the mind grasps an object, the object is cognized as occupying space and time. For space and time, as conditions of the possibility of experience, are transcend**ental**. An object that does not belong to space and time is not really an object at all. Put differently, the world "outside" space and time is transcend**ent**.

The criterion distinguishing the aesthetic from the logic is that the former is receptive whereas the latter is spontaneous. The spatiotemporal form of the world is given to me, but the causal regularities of the world I must work out through observation and inference (e.g., causation and correlation are not distinguished in experience itself but through the activity of the understanding).

### Back to Wittgenstein

Wittgenstein can be understood as carrying out a project similar to Kant's transcendental philosophy (6.13). Unlike Kant, however, Wittgenstein does not distinguish the world in itself (the noumenal world) from the world as it appears to me (5.62, 5.63). Through solipsism, Wittgenstein makes realism and idealism converge (like the squeeze theorem). That is, for Wittgenstein, realism, idealism, and transcendental idealism are expressions with no difference between them (an extended reading of 5.64).

> **2.012** In logic nothing is accidental: if a thing can occur in a state of affairs, the possibility of that state of affairs must already be prejudged (präjudiziert) in the thing.
> 
> **2.0121** […] Just as we can never think of spatial objects outside space, or temporal objects outside time, so we cannot think of any object apart from the possibility of its combining with others. If I can think of an object in the context of a state of affairs, I cannot think of it apart from the possibility of this context.

Let us call the "possibility of combination" of an object its transcendental condition. Then, unlike Kant, Wittgenstein understands the transcendental condition of an object as belonging to the object—indeed, as what determines the object in the first place. This is possible because, as said above, for Wittgenstein there is no difference between realism and idealism.

Another point at which Wittgenstein departs from Kant is that he does not distinguish the aesthetic from the logic. We might put it this way: for Wittgenstein, the transcendental aesthetic belongs to the transcendental logic. If I can think of objects only in space and time, this is because of the logical structure of the world, not because of the subject's sensibility.

> **Transcendental Logic v. General Logic**
>
> Kant distinguishes transcendental logic from general logic. General logic is the form[^1] of thought abstracted from *all content* of thought. Transcendental logic, by contrast, abstracts from *empirical content* but retains the a priori relation to objects. For example, "p → q" is a product of general logic, whereas "p is the cause of q" is a product of transcendental logic. I interpret Wittgenstein as not distinguishing transcendental logic from general logic.

[^1]: In the Kantian context, "form" does not mean syntax in the sense of modern logic but the minimal criteria that thought must satisfy in order to be thought at all (e.g., the law of excluded middle, the law of non-contradiction). In the Wittgensteinian context, "form" seems to carry both meanings at once: syntactic rules, and the minimal criteria that thought must satisfy. For the limits of thought are the limits of language, and the limits of language are drawn through syntax.
