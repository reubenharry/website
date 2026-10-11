---
title: "Interpretability"
slug: "interpretability"
date: 2026-09-21T17:00:00-04:00
draft: true
description: "Interpretability doesn't exist?"
series: "The Concept of Mind"
seriesOrder: "0"
---

astrology: for these rules to even be definable, the real world has to work like Mario, where the manifest image is the true description of the world, not an emergent one.
A theme of scientific progress is the repudiation of this worldview. Take evolution, for instance. The really controversial 
    was that it showed a way in which the species of the world are not a
        hardcoded 
            but emerge
        Rerunning the world might produce a similar distribution of species, but different specifics.
    that the delineation between species is a function not just of the world, but the human understanding of it:
        on the timescale of human civilization, and at 
            horses make sense as an abstract category

good: in mario, the scientific image is the pixels and the manifest image is the game state, but one can parse the latter from the former: the relation is entirely clear

Pausing
A quick digression on linguistics.
Ryle uses this analogy of the average taxpayer. As in so happens, expressions like this are a classic object of study in linguistics, where they are known as quantifiers. Other examples include "everyone", "no one", 
    The noteworthy thing about all of these is that they can be used wherever you might normally use a noun phrase like "Barack Obama". For instance: "_ pays 100K in tax per year" can be filled by either. But whereas "Barack Obama" refers to a particular person in the world (or the manifest image of the world), "the average taxpayer" is not one thing. Rather, it is a 
    ...continuation
The occasional sailor
Continuized objects are quite common in mathematics. In statistics, one often speaking of the effective sample size 
    The draws are not independent, but yield an estimate of an expectation with the same error as 10 independent draws. 
type error 
John Smith is also continuized: the quadrant
In physics, the adjective "effective" is used in the same way. An effective theory is one that, in effect, gives the 
    So if you said that 
        but the price you pay is that the truth is now relative to the observer's goals: 

What is the pattern connecting these examples? The central issue at stake is the relationship between the manifest image and the scientific image. Agency, for example, is a concept that lives in the manifest image, while determinism is a concept that lives in the scientific image. Similarly the notion of a living thing is a concept that lives in the manifest image, while the elan vital is being searched for
    In each case, the assumption is that a property in the manifest image requires a property to be true in the scientific image. Being alive (manifest image) requires the elan vital (scientific image). Being conscious (manifest image) requires the soul (scientific image). And having agency (manifest image) requires non-determinism (scientific image). "True" blueness (manifest image) requires physical blueness (scientific image).
    
    In the Mario view of the world, this makes sense: the manifest image is really just a higher level (chunked) description of the scientific image.


mozart qualia of goodness in notes or in mind
meaning of a sentence: (A) what is the meaning attached to, (B) renormalization, (C) HS transform

--

Interpretability is an increasingly popular topic in AI research, but people have been framing their research around "opening the black box" of a neural net since the early days of deep learning. 
The goal, to understand what a neural net "knows" and what it is doing under the hood, is just the natural extension of the questions philosophers, neuroscientists and psychologists have always asked about human cognition.


This series of essays presents a sceptical take on interpretability, arguing that it is asking the wrong question. In particular, instead of asking "where is the symbolic structure hiding in a neural network", the question that will actually yield insight is: "why does the behavior of neural networks seem so counterintuitive in the first place?".
The goal is to build up a set of tools, conceptual and mathematical, to express what interpretability gets wrong, and understand how to think about intelligence instead.


<!-- This is a series of essays about interpretability, how it rests on a symbolic way of thinking about cognition, and why it is not as good an idea as it seems.  -->


I wrote a piece for Noema about [the 20th thinkers associated with this kind of scepticism about symbolic AI]() a few years ago; the goal here is to approach the topic in a format more tolerant to technical detail. In particular, I want to write about the role conditional independence, effective theories, and statistical mechanics play in the story. As these topics suggest, I think statistical physics is a good place to look for intuitions about cognition. Emergence, for example, is a key concept in condensed matter theory, where it is understood not just conceptually, but in very precise, quantitative terms.

    introducing the distinction between form and content (syntax and semantics) through the analogy of Echo versus an echo, but here I want to write for a more technical audience, where I can say more about the mathematical tools I think that should be brought to bear. These are things like conditional independence, effective theories, and statistical mechanics.

Contents:

1. [Gilbert Ryle, the average taxpayer and the Big Mistake of a Special Kind]()
2. [Edwin Jaynes, the Bayesian mind, and the mind projection fallacy]()
3. [The Cartesian intuition, essentialism and false dichotomies]()
4. [Effective theories and non-local objects]()
5. [The route to an answer]()

<!-- To use a computational analogy that dominated thinking in the second half of the 20th century, the goal of interpretability is to find the software implicit in a neural network's parameters.
    In this sense, interpretability research conforms to the vision of symbolic, or "Good Old Fashioned" AI, which analogously tries to determine and (reproduce in silico) the mind's software running on the brain's hardware.

Before the ascendancy of ML in the 2010s, it seemed evident to many people that neural nets went against this symbolic vision, and as a result, would not be able to do various kinds of cognitive task that required systematic behavior, like producing grammatical expressions, let alone be able to write meaningful natural language or code.
    
As they started to be able to do exactly these tasks, it seemed evident to most people that they were able to generalize and think. But rather than being extinguished, 


symbolic AI has mostly vanished from the serious landscape of AI research.

the software might not be written out explicitly, but it is there and the goal of the scientist is to tease it out.


researchers' Good Old Fashioned intuitions have stayed the same, but have refocused on interpretability, the quest to tease out the legible software from the statistical model that comprises modern AI. -->

<!-- that
    RNNs did not respect grammatical tree structure, 
went against the grain of the mainstream in cognitive science and AI, which aimed to 
    build models in the spirit of digital computation
    That is, the mind is the software to the brain's hardware -->


