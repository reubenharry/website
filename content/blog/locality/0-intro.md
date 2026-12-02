---
title: "Interpretability"
slug: "interpretability"
date: 2026-09-21T17:00:00-04:00
draft: true
description: "Interpretability doesn't exist?"
series: "The Problem with Interpretability"
seriesOrder: "0"
---

confusion:
    let's get the model right.
    model 1 is: brain - mind - behavior
    model 2 is: i/o description of brain: regress to find model (see the bird model)
    model 3 is: mind's model of world has conditional indeps: acoustics - syntax - meaning

    this piece should go near the start
    DO: imports
> what are things made of
what is ai about? syntax semantics difference, illustrated by xkcd
ai is about the manifest image
operationalizes a philosophical problem
traditional assumption is that manifest image (high level) is built hierarchically from the scientific image. for example, the definition of a bird
the main reference point is computer science and mathematics, where complex abstractions are built from simple parts, in stages. 
    for example, grand theft auto driving: description of the world, built from parts
indeed, this conception of the world is realized in computer games
scepticism: ryle...

    Locality. This XKCD illustrates a point that anyone who worked on AI for a while appreciates: there are tasks that are local, in the sense of being 
        and tasks that are more global in nature. In natural language processing in the 2010s, the distinction was always apparent, it being the frontier that pushed back by deep learning. For instance, to take an English sentence and work out the tense of the verb amounts to a dictionary look up
        
        . The sentiment of the sentence, on the other hand, motivated by the need to automaticaly assess product reviews, defies a simple procedure. 
            tense, or pitch 
            but speed of speech? sentiment?

        How can this distinction between local and global information be characterized more precisely? cond indep

        Humans are 

        or: global properties are properties of the agent's belief





reference vs sense
form vs content
extension vs intension
syntax vs semantics
scientific image vs manifest image
real vs virtual
analog vs digital
local vs global
low level vs high level


clarity:
    what people think is the physical description is an effective description. so e.g. when people talk about physical objects touching, this only makes sense on the level of the effective description (so saying that they're not really touching doesn't make sense). Similarly, statements about the soul or the mind only make sense on the level of the effective description; there is no essential property in the physical description

stat mech of nn vs stat mech of data

Effective theories and ocassional sailors
post stating that effective theories are important in physics and then distilling the essence
the core technical idea of an effective theory is to marginalize out a variable and absorb the effect into a term in the world:
    blurring the world and the model
occasional sailors
    effective theories and rg abstractly:
        x | theta -> f(x) | theta' : so two ways of writing distribution:
            p(x,y|theta)dy or p(x | theta')

"In interpretability research, the term ‘feature’ is used in two related ways: as a ground-truth
property of a data distribution that a model can learn, and of the model component (e.g., activation) that represents
that property."

Papers about interpretability all go the same way. They start with a reflection on the abudance of structure in data, and how we need to understand how neural nets learn it. They then make idealized 

input - belief - structured action - output: systematicity is on latents

"This property is crucial for the last two RG outputs we discussed in the last section: i) the identification of effective
features that contribute most to a safety-relevant observable and ii) the empirical or theoretical bounds on how much
neglected, fine-grained fluctuations can impact that observable. We refer to this last point as hierarchical conditional
independence, a Markov-like property of an RG flow that preserves the hierarchy of effective theories along some scale.
This means that the effective theories, and the interactions they describe, can really be treated as independent since
coarse variables at a given scale act as sufficient summary statistics for finer variables at the next, more microscopic
scale16. Physicists often impose this requirement by ensuring that RG schemes preserve locality across scales, which
puts quantitative bounds on short-range fluctuations generating anomalous large-scale behavior."


topics to cover:
    rg group is mind projection: hierarchical model: first choose hamiltonian, then distribution over state

important: text as sufficient stat for spoken language

Borges examples of mind projection fallacy. instructive?

observation as form, latent as content. i think so. 

what's confusing me right now is whether the fallacy is in misidentification of form (thinking box is in world) or of content (thinking scene graph is latent)

A striking example of the mind projection fallacy is seen in people's intuitions about physical objects. It seems obvious that
    is a simple thing to define 

The quietist perspective is that finding the source of the mismatch between people's intuitions and reality is the key to understanding
    It seems intuitive that extracting words from an acoustic signal is an uncomplicated process. You might think it would work as follows: first you divide the acoustic signal into chunks, corresponds to the phonetic 
    This is largely language independent. Then, depending on the language you are working with, you identify the phonemes these units correspond to. Then the morphemes, and then the words. 
    It seems obvious that when you hear a "t" sound, like the end of the word "cat", it seems obvious that it corresponds to something happening at a particular time point of the acoustic signal. The "t" is, obviously, in the sound.
    Similar things could be said of vision. Trees, post boxes, buildings are easy to identify because they are in the world. So all you have to do is look and they are there.
    Then you identify the 
        Words are built up of morphemes, and morphemes of phonemes, which themselves depend on the phonetic content of the signal. So it seems obvious that the extract the words
    


The question
    How does such a counterintuitive approach work?
    A better question would be: why does deep learning strike us as so counterintuitive?
Among the motivations for wanting to understand neural nets is a desire to create safer and more reliable systems. Mostly however, I think that people want to understand them it appears that there is something counterintuitive that is yet to be understood. It is easy to see why people think it is counterintuitive; the way we naturally describe cognition is in terms of manipulating concepts (plots of plots, events, physical objects, ideas, beliefs, etc.), none of which are present in an explicit way in a neural net.
        of a world that contains abstractions
        but none of these are manifestly present in a neural net.
        three options: deny that neural nets really think, insist that that the abstractions we 
            are present but hidden. And third: 
        todo: this is the instance of the compatibilism pattern as pertains to cognition.

note: classical approach is to say that manifest image is semantic, and the form is syntactic. but they are wrong on all counts: manifest image is continuized, and the form is ALSO continuized


form is the sufficient stat, is the idea.

at heart, my thesis is that the syntax-semantics (form-content) distinction is entirely in the manifest image, not between the manifest and scientific image.
note to self: you forgot the whole point of the quadrant: form and content on left bank, AND on right bank. also: use the bank analogy: it worked well, no?


truly, form and content are constructed jointly to obey invariance under translation of the latter

essentially, after developing the "symbolic AI is built on the mario view of the manifest image" idea, you need to say that interpretability, as it is typicallty done, is symbolic AI

applying the belief hypothesis to minds: a mind is an object in an agent's belief state.



    blueness being a property of the manifest image does not imply that not-blueness is a property of the scientific image
The manifestation of the mind projection fallacy here is the idea that the scene graph is not a description of the world at all, but rather a description of the agent's inference about the world. If this is the case, it makes no sense to try to infer the "true" scene graph, any more than it would to infer the "true" distribution describing the position of a particle.
Initially, this perspective seems counterintuitive: looking around, objects like a birch tree, the blue sky, the door of your apartment all clearly appear to be there, in front of you, in the world. The idea is that the whole thing you are used to thinking of as the outside world is not that at all
A conclusion you might draw from this is that the "real" world is grey and drab, bereft of color and other properties. But, on this viewpoint, this is the fallacy again -- greyness and drabness are properties exactly like redness; they live in the agent's mind just as much as redness does.



something about end to end stuff: pulling back the ends is really important and needs to be integrated into the story
conditional independence, relatedly

Describing someone as being lucky is an example of the mind projection fallacy. Taken literally, the idea would be that a lucky person receives dice rolls 
    that are tilted in their favor. But, to state the obvious, luck is not actually a property of a person, even if we play a game of pretending that it is. Rather, 
    Note: this is an effective model of the world, but obviously a wrong one


    later:
But cognition is especially interesting because it involves Bayesian statistics in a second way: the mapping itself, from sensory data to actions, seems like it could be naturally described by thinking of the mind as a "scientist", going from data (coming from the senses) to a belief about the world, and then from that belief to actions. 

the vertical dichotomy: grey drabness of noumenal world, virtual lines and virtual sounds. real vs virtual blue.

Take for example Yann LeCun, a Turing award recipient for foundational contributions to deep neural networks, and also an advocate of the view that large language models are limited, by design, to a shallow understanding of the world. In a remark that directly recalls the attitude of symbolic AI, he describes human language as an "imperfect, incomplete, and low-bandwidth serialization protocol for the internal data structures we call thoughts”. For him, and so many others, it isn’t an analogy to see minds as software, brains as hardware, and thoughts as data, but rather a scientific principle.


Pausing
A quick digression on linguistics.
Ryle uses this analogy of the average taxpayer. As in so happens, expressions like this are a classic object of study in linguistics, where they are known as quantifiers. Other examples include "everyone", "no one", 
    The noteworthy thing about all of these is that they can be used wherever you might normally use a noun phrase like "Barack Obama". For instance: "_ pays 100K in tax per year" can be filled by either. But whereas "Barack Obama" refers to a particular person in the world (or the manifest image of the world), "the average taxpayer" is not one thing. Rather, it is a 
    ...continuation
The occasional sailor
Continuized objects are quite common in mathematics. In statistics, one often speaking of the effective sample size of a set of correlated draws from a distribution.
    The draws are not independent, but yield an estimate of an expectation with the same error as 10 independent draws. It is as if we have 10 independent draws, therefore. But an effective sample is not a sample, any more than the average taxpayer is a particular taxpayer.
In physics, the adjective "effective" is used in the same way. An effective theory is one that, in effect (or really, in expectation) gives the same answer as the more complex theory it replaces.
    So if you said that 
        but the price you pay is that the truth is now relative to the observer's goals: 
type error 
John Smith is also continuized: the quadrant

elsewhere:
Interpretability is a big topic in AI research these days, but people have been framing their research around "opening the black box" of a neural net since the early days of deep learning. The promise of the enterprise is to "decompile" the behemoth that is a neural net, to find the algorithms that it is "really" running under the hood, and so to make its behavior predictable and controllable.


--

In January 2024, the official Canada Twitter account tweeted one of my favorite tweets of all time:

> Did you know that the symbolic #BlueJay isn't really blue...In fact, we see them as blue due to the way light reflects off of the inside of their wings! Despite the optical illusion, these birds are beautiful and are part of the logo for our #Toronto

The premise of this series of essays is that there is a category error in the way we think about AI interpretability that is not unlike the confusion displayed in this tweet.

Interpretability research is about uncovering the structure in neural networks, that is, how it represents concepts, and the algorithms with which it manipulates them. The premise, that there is such a thing to be uncovered, is undoubtedly true in many idealized settings with formally specifiable tasks, like modular arithmetic, or playing a computer game. Since the nature of this structure is clear, the central problem is to understand how it gets learned and represented in the parameters of a neural net.

It is often taken for granted that structure in the real world is equally amenable to specification, so that the core challenge is the same. But characterizing the structure of the world is a much more nebulous enterprise. Not only are things like the plot of the book or the meaning of a sentence slippery, but even conceptual categories like rain, Paddington bear and life, as well as physical objects and events are counterintuitively hard to make precise.

I wrote a piece for Noema about [the 20th thinkers associated with this kind of scepticism]() a few years ago; the goal here is to approach the topic in a format more tolerant to technical detail. In particular, I want to write about the role conditional independence, effective theories, and statistical mechanics play in the story. As these topics suggest, I think statistical physics (rather than software engineering) is a good place to look for intuitions about cognition. Emergence, for example, is a key concept in condensed matter theory, where it is understood not just conceptually, but in very precise, quantitative terms.

    In its efforts to decompile the rules, knowledge and algorithms inside a neural net, interpretability research is, to its detriment, a refuge for symbolic thinking about cognition. And the problem with the symbolic mindset is that it confuses what is out in the world with what is in our model.

Contents:

1. [Gilbert Ryle, the average taxpayer and the Big Mistake of a Special Kind](/1-the-error.md)
2. [Edwin Jaynes, the Bayesian mind, and the mind projection fallacy](/2-the-error-part-2.md)
3. [Statistical mechanics, entropy, and the manifest image](/4-stat-mech.md)
4. [The Cartesian intuition, essentialism and false dichotomies](/3-the-dichotomy.md)
5. [Interpretability, its successes and the hard question](/4-problem.md)
6. [The route to an answer](/5-solution.md)


<!-- This series of essays presents a sceptical take on interpretability research. In a sense, the goal is to convince you that the confusion exhibited in this tweet is exactly what is behind our stubborn committment to symbolic thinking about cognition, and more recently, interpretability research. -->

<!-- The goal of this series of essays is to get to the root of why this structure is at once so obviously present and also so hard to pin down.

argue that our intuitions about what structure must be represented in a neural net is the product of a kind of category error, that confuses objects in the world with objects in a model. The consequence of this category error is the kind of literal approach to symbolic structure that doomed the symbolic AI research program, and is now being resurrected in contemporary interpretability research. -->

<!-- The literalism about structure which arises from this confusion, which doomed symbolic AI, is being resurrected in contemporary interpretability research. -->



<!-- The goal, to understand what a neural net "knows" and what it is doing under the hood, is just the natural extension of the questions philosophers, neuroscientists and psychologists have always asked about human cognition. -->
    






<!-- 
 arguing that it is asking the wrong question. Instead of "Where are the symbolic representations of the world's structure in a neural net?", we should ask what that structure really amounts to, and why it is so hard to pin down.
    is whether that apparent structure is really in the world in the first place.
or: Should we really be trying to find the representations of symbolic structure in a neural network, and to the extent we should, what actually is it that we are looking for?
or: views a neural network as containing a piece of software, consisting of rules and information
    strategies.
or: i -->

<!-- : it is mistaking structure in an effective model of the world for structure in the world itself.  -->


<!-- This is a series of essays about interpretability, how it rests on a symbolic way of thinking about cognition, and why it is not as good an idea as it seems.  -->

<!-- introducing the distinction between form and content (syntax and semantics) through the analogy of Echo versus an echo, but here I want to write for a more technical audience, where I can say more about the mathematical tools I think that should be brought to bear. These are things like conditional independence, effective theories, and statistical mechanics. -->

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


