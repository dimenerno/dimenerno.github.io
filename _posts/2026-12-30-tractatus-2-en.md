---
layout: post
title: "Tractatus, Proposition 3"
date: 2026-12-30
tags: ["Philosophy", "Logic"]
related:
lang: en
---

## Picture Theory

Q) What makes a **score** a score *as such* — rather than mere ink marks inscribed on paper?   
A) The fact that it represents some **music** (4.011)

Q) Then how is it possible for a score to represent music?   
A) Because the score and the music share a certain form — **musical form** (4.014)

$$
\begin{CD}
\text{Score} @>{\text{musical form}}>> \text{Music}
\end{CD}
$$

For instance, music is a temporal sequence of pitches. As a function, it is $\mathfrak{m}: [0, 1] \to \mathbb{R}$. That is, music has a two-dimensional form. A score represents music by sharing this two-dimensional form: the horizontal direction of the score expresses the temporal progression of the music, and the vertical direction expresses the pitch of the note played at that moment.

As another example, what makes a **picture** a picture *as such*, rather than mere stains on a canvas? The fact that it represents some **scene**. Then how is it possible for a picture to represent a scene? Because the picture and the scene share a certain form — **pictorial form**. Perspective and foreshortening are instances of pictorial form.

Let us apply these examples to the Tractatus.

Q) What makes a **proposition** a proposition *as such* — rather than a mere string of signs?   
A) The fact that it represents some **situation**[^situation]

Q) Then how is it possible for a proposition to represent a situation?   
A) Because the proposition and the situation share a certain form — **logical form**

$$
\begin{CD}
\text{Proposition} @>{\text{logical form}}>> \text{Situation}
\end{CD}, \qquad
\begin{CD}
\text{Elementary proposition} @>{\text{logical form}}>> \text{State of affairs}
\end{CD}
$$

For example, consider the following two sentences.

1. The child is sleeping.
2. A green thought is sleeping.

1 is a proposition that represents a situation, whereas 2 is a nonsensical (unsinnig) string of signs that represents no situation at all. In that sense, 2 merely looks like a proposition; it is not one.

Why, then, does 2 fail to represent a situation? Because the signs composing 2 have been combined in a way that violates logical form.[^reading] Let us revisit the example from the previous note. Suppose the world consists of three objects a, b, c, and that their possibilities of combination are as follows.

|       | a   | b   | c   |
|-------|-----|-----|-----|
| **a** | ╳   |     | ╳   |
| **b** |     | ╳   |     |
| **c** |     |     | ╳   |

The table above shows how objects can combine, that is, the **logical form** of the world.[^form] For signs to express a proposition, they must share logical form with the world. If we analyze the sentence "The child is sleeping" down to the level of objects — say, as ab ∨ bc — it comes out as a truth-function of elementary propositions depicting states of affairs that the logical form of the world permits. But if we analyze "A green thought is sleeping" — say, as aa ∧ bb, or abc, or ed — combinations that are not permitted appear.[^sachverhalt]

Wittgenstein's idea that a proposition is a kind of picture sharing logical form with a situation is called the **picture theory** (3.11).

## Saying and Showing

> **3.** The logical picture of the facts is the thought.

By 3.11 and 3, we can say that Wittgenstein identifies thoughts with propositions. This has the following implication: a thought that does not follow logical form is *not a thought*. It is a pseudo-thought (Scheingedanke) in the guise of a thought — just as a movement of pieces that does not follow the rules of chess is not a game of chess.

| Rules of chess     | Logical form              |
|--------------------|---------------------------|
| Movement of pieces | String of signs           |
| Game of chess      | Proposition (= thought)   |

How do we come to know the rules of chess? First, note that the rules of chess are not part of the content of a game of chess. For a game of chess is nothing more and nothing less than a sequence of movements of pieces. **The rules of chess are not a chess piece.**

But if we observe games of chess from a third-person point of view, we can *see*, for example, the rule that the bishop moves diagonally. Even someone unfamiliar with the rules of chess would come to *see* the rules completely, if given which games of chess are possible — even though no game ever explicitly *says* the rules.

Applying this discussion to the Tractatus: because propositions follow logical form, they cannot speak about logical form. For content about logical form to be contained in a proposition would be like the rules of chess being contained among the chess pieces, which is impossible (if the rules of chess were one of the pieces, we would need a higher-order rule governing how the piece "rules of chess" moves). Yet what Wittgenstein seems to mean is that we can *see* the logical form of the world from which propositions are possible (4.12, 4.121, 4.1212).

### Paradox of the Tractatus

What is strange, however, is that Wittgenstein *speaks* about logical form in the Tractatus (2.18, 2.2, 3.315, 3.327, etc.). Isn't this self-defeating? The answer is that it **is**. Wittgenstein himself is aware of this, and so he says:

> **6.54**   My propositions serve as elucidations in the following way: anyone who understands me eventually recognizes them as nonsensical, when he has climbed out through them — on them — over them. (He must, so to speak, throw away the ladder after he has climbed up it.) He must overcome these propositions; then he sees the world rightly.

That is, the propositions of the Tractatus are not propositions, since they attempt to speak *about* propositions. And since propositions and thoughts coincide, the Tractatus contains no thought (Gedanke) whatsoever.

But isn't this, too, a contradiction? If the Tractatus has no content, then its content cannot be "The Tractatus contains no thought"! For "The Tractatus contains no thought" is itself a thought. Let us call this the problem of the **liar paradox of the Tractatus**.

The liar paradox of the Tractatus is a very difficult problem, and the two interpretations of the Tractatus can be seen as diverging in how they answer it. For now, let us set it aside and return to Wittgenstein's theory of propositions. Before kicking away the ladder, we must first climb it.

## A Priori Truths

A truth independent of experience is called **a priori**. Traditionally, the a priori was conflated with necessity (true in every case) and analyticity (true without content), but since Kripke's *Naming and Necessity* (1972), the majority view has been that the a priori and necessity must be distinguished. Since the Tractatus predates *Naming and Necessity*, it is not entirely free of conflating the a priori with necessity and analyticity.

Wittgenstein says that an a priori truth is one whose truth is determined by logical form alone (3.04). In the case of a picture, however, to know whether it is true we must compare it with reality (2.223). Hence there is no picture that is true a priori (2.225).

For example, consider the following two sentences.

1. It is raining.
2. It is either raining or not raining.

1 represents a situation, but we can know whether it is true only by looking out the window. 2 is true without looking out the window, but it tells us nothing about the weather. That is, a proposition with content is not a priori, and an a priori proposition has no content.

> [!NOTE] Synthetic a priori judgments
> For Kant, "Every event has a cause" is a judgment that is both a priori and contentful, i.e., a synthetic a priori judgment. According to the discussion above, there is no place for such judgments in Wittgenstein. He understands the law of causality not as a picture of the world but as a form of the world (6.32).

> [!TIP] God and Logic
> Can God create a world that violates the laws of logic? Wittgenstein's answer is no. But this does not mean that God's power is limited; it means that the expression "an illogical world" itself represents no situation (3.031). Moving a bishop in a straight line is not playing chess unusually; it is not playing chess at all.

## Propositional Sign

When a thought (= proposition) is expressed so as to be perceptible by the senses, the perceptible part — the sounds or ink marks — is called the **propositional sign**. A proposition is a propositional sign in its projective relation to the world (3.12).

$$
\text{Propositional sign} \xrightarrow{\text{projection}} \text{Proposition}
$$

Note that the propositional sign is not a collection of signs (3.142) but a **fact** (3.14). In the earlier example, ab and ba were distinct states of affairs. Yet "ab" and "ba" consist of the same signs. So the difference between them lies not in which signs are present but in how the signs are arranged. In short, it is the fact that "a" stands to the left of "b" that represents ab (3.1432).

## Names and Propositions

In a completely analyzed proposition, a simple sign corresponding to an object is called a **name** (3.2). "Leo XIV" is grammatically a name, but since it refers to a complex, it is not a name in Wittgenstein's sense.

| Sign                    | World              |
|-------------------------|--------------------|
| Name                    | Object             |
| Elementary proposition  | State of affairs   |
| Proposition             | Situation          |

Frege held that both names and propositions have sense (Sinn) and reference (Bedeutung). According to Wittgenstein, by contrast, names have only reference and propositions have only sense (3.3). Names are like points; propositions are like arrows (3.144). A point merely indicates something, but an arrow has a direction. The direction of a proposition is that it can be true or false.

### Context Principle

> **3.3** Only propositions have sense. Only in the context of a proposition does a name have reference.

This inherits **Frege's context principle**. In the previous note, we saw that an object cannot be thought of apart from its possibilities of combination with other objects. The context principle is the linguistic counterpart of this.

| World                                             | Language                                        |
|---------------------------------------------------|-------------------------------------------------|
| Objects appear in states of affairs               | Names refer within propositions                 |
| Form of an object = possibilities of combination  | Form of a name = possibilities of combination   |

Here, however, a circle arises. The reference of a name is elucidated through propositions containing that name. But those propositions can be understood only if the reference of the name is already known (3.263). How, then, do we enter language? One answer is that we do not first learn the reference of names and then understand propositions; rather, we grasp both *at once* as we learn how to use propositions.[^circle]

## Sign and Symbol

> **3.32** The sign is what is sensibly perceptible in a symbol.

The same sign can be different symbols (3.321). Consider the following three sentences.

1. The morning star *is* bright.
2. The morning star *is* the evening star.
3. There *is* a morning star.

The single sign "is" is used as a copula in 1, as a sign of identity in 2, and as an expression of existence in 3 (3.323). That is, there is one sign and three symbols here. Wittgenstein says that the whole of philosophy is full of confusions of this kind (3.324).

How, then, can we recognize the symbol in the sign? Wittgenstein's answer is that we must look at how the sign is *used* (3.326).

Let us return to the chess analogy. What makes a piece of wood a bishop? Not its shape, but the rules by which it moves. Even if you lose the bishop and replace it with a bottle cap, it is a bishop so long as it moves diagonally. Conversely, a sign that is not used according to any rule means nothing.

### Russell's Paradox

Does the set of all sets that are not members of themselves contain itself? To block this paradox, Russell proposed the **theory of types**: a theory that assigns types to objects and functions and forbids a function from taking as its argument anything of the same or a higher type than itself.

Wittgenstein says that such a theory is unnecessary. Suppose the function $F(fx)$ could be its own argument, and write $F(F(fx))$ (3.333).[^notation]

| Expression  | Type                        |
|-------------|-----------------------------|
| $f$         | $e \to t$                   |
| Inner $F$   | $(e \to t) \to t$           |
| Outer $F$   | $((e \to t) \to t) \to t$   |

The two $F$s have different forms and are therefore different symbols. All they have in common is the letter "F"; they are a kind of homonym. Hence a function cannot be applied to *itself*. The paradox is not forbidden; it is not even possible in the first place.

Here the distinction between what is said and what is shown reappears. In laying down his rules, Russell had to *speak* about the meanings of signs (3.331). But "$F$ cannot be its own argument" is a statement about logical form and so cannot be said. It *shows itself* in a correct notation.

## Propositions in Logical Space

A proposition determines a place in logical space (3.4). In the earlier example there were five states of affairs: ab, ba, bc, ca, cb. Since each state of affairs independently obtains or does not obtain, there are $2^5 = 32$ possible worlds. A proposition then divides these 32 worlds into those in which it is true and those in which it is false.

| Proposition | Number of worlds in which it is true |
|-------------|--------------------------------------|
| ab          | 16                                   |
| ab ∧ bc     | 8                                    |
| ab ∨ bc     | 24                                   |
| ab ∨ ¬ab    | 32                                   |
| ab ∧ ¬ab    | 0                                    |

The more possibilities a proposition excludes, the more it says. Tautology and contradiction are the limiting cases: the former says nothing, and the latter says the most. For this reason, the two are not nonsensical (unsinnig) but senseless (sinnlos).

---

[^situation]: A state of affairs (Sachverhalt) is an atomic combination of objects, which an elementary proposition depicts. When referring to what propositions in general — including complex propositions — represent, I use "situation" (Sachlage).

[^reading]: This is the view of the traditional reading. The resolute reading opposes this view on the basis of 5.4733.

[^form]: Form is the possibility of structure (2.033). Structure is the way objects are actually combined (2.032).

[^sachverhalt]: Since a state of affairs is by definition a (possible) combination of objects, there are no states of affairs corresponding to aa, abc, ed, and so on in the first place.

[^circle]: In *Empiricism and the Philosophy of Mind*, Sellars develops a position emphasizing the holism of language through his critique of the "Myth of the Given."

[^notation]: $F(fx)$ is a function that takes the function $f$ as its argument. In modern notation it is closer to $F(\lambda x. fx)$, or simply $F(f)$. Here $x$ does not stand for any particular value but marks the argument place of $f$.
