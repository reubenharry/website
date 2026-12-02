---
title: "Statistical Mechanics"
slug: "statistical-mechanics"
date: 2026-09-21T17:00:00-04:00
draft: true
description: "What is statistical mechanics?"
series: "The Problem with Interpretability"
seriesOrder: "4"
---

<!--
the interesting point with stat mech is that a high level or emergent theory comes from the observer's incomplete knowledge or limited computational power. the world doesn't naturally chunk

how to arrange the ideas:
- two questions: what is an alternative way to think about how high and low level relate?
- in thermo, the high level turns out to be a description of an agent's belief about the low level
- crucially, the high level description is motivated by the agent's incomplete knowledge of the low level. high level description in not latent variable in generative process of low level.
- the mistake of thinking that macrostate is in the world (i.e. the original assumption of thermodyamics and caloric fluid). the mind projection fallacy
- finish with the observation that this is Ryle's category error, in a precise form
-->

The second question is how to make Ryle's intuition precise. The intuition being that we are committing a category error when we look for a physical correlate of consciousness, or even a 
  algorithmic correlate of cognition




#

So what is the world made of? The upshot of the previous installments in this series of articles is that it's all very well to say that cognition is about learning representations, but much harder to formalize the structure of the world as humans perceive it. In the language of [the previous articles in this series](todo), the issue at stake is the relationship between the low level (the world in physical terms) and the high level (the world described in terms of human concepts).

While symbolic AI draws from the toolkit of logic and computer science, one of the premises of this essay series is that the right toolkit for understanding cognition is that of statistical physics. 

In the 19th century, a number of concepts, like entropy and heat capacity, as well as heat and work, were motivated empirically in the effort to understand the efficiency of engines. An effective theory of thermodynamics was developed, but the mystery this presented was how to relate this theory to the already well understood picture of classical mechanics. What are heat and work in terms of momentum, position, energy and so on? What actually is entropy?

The question is now long since settled mathematically: the high level description lives in the space of distributions over the physical state, which is the low level. But as far as finding a lesson about high and low level descriptions that illuminates the understanding of AI, it is the interpretation of these facts by Edwin Jaynes that I want to highlight below.

Jaynes was a physicist, a student of Oppenheimer in fact, who is equally well known for his work on Bayesian statistics. Regarding statistical mechanics, his insight was that the distributions it involve should be understood as representations of beliefs. 


### What is a physical system?

A classical physical system is characterized at a given time by the positions and momenta of a set of $n$ particles. Imagine atoms moving around in a box, for example. So, the state $s \in S$ of the system at a given time is a vector of length $6n$ (6 for the 3 coordinates (x,y,z) of position and 3 coordinates of momentum). Call this the *microstate* of the system.

For a real system, like a gas in a box, $n$ is enormous - on the order of $10^{23}$, so $S = \mathbb{R}^{6\cdot 10^{23}}$. Moreover, we certainly can't measure the positions or momenta of individual atoms. So we are in a state of incomplete information. The Bayesian attitude - and this is not special to physics - is that when faced with incomplete information, it is rational to characterize our uncertainty by a distribution. In the present case, this would be a distribution over microstates, i.e. over vectors of length $6n$. 

What distribution? Jaynes' idea is that we should obtain the distribution (which in Bayesian terms is what you'd call a prior) by **choosing the most entropic distribution that satisfies known constraints**. The rationale is that entropy is a measure of uncertainty, so essentially we should try to be as uncertain as possible, and no more uncertain than that. 

For the problem of interest, the constraints are several. First, we know (or assume) the space of possible states. Second, we know that energy doesn't change over time in a closed system. Energy, $H(s)$, which is a real-valued function that is determined entirely by the state $s$, can be measured, so let's say we know it has (up to noisy measurement) a fixed value $H_1$. Third, we want a distribution that doesn't change over time (at least, this is the assumption behind *equilibrium* statistical mechanics).

It's then not hard to show that the most entropic distribution is a uniform distribution over all states $s$ which have energy $H(s) = H_1$. This distribution is known to physicists by the name of the *Microcanonical ensemble*[^1]. It is typically presented in a frequentist way as a collection of "copies" of the system, whatever this means, not as a description of uncertainty.

[^1]: I am sweeping over subtleties to do with entropy in continuous spaces, measures and Liouville's theorem. See [Ariel Caticha's book](todo) for the importance of the incompressibility of phase space.

If what one knows is not a fixed energy $H_1$ but the expectation of $H(s)$ under the distribution, i.e. $H_2 := \int p(s)H(s)ds$, then the most entropic distribution takes the form:

$$
p(s) \propto e^{-\beta H(s)}
$$

where $\beta$ depends on $H_2$. This is known as the *Canonical ensemble*, and in machine learning as the Boltzmann distribution.

## Macro and micro

We now have two spaces to consider. There is the space of physical states, $S$, with you could call the "microspace". Then there is the space of equilibrium distributions, $D(S)$, the "macrospace". 

These are very different spaces, both mathematical and conceptually. Conceptually, a point in $S$, which is called a *microstate*, is a fully determined physical state of a system. A point in $D(S)$, which is called a *macrostate*, is a belief about the state of the system. Mathematically, $D(S)$ is actually quite low dimensional; it suffices to specify, for example, $T = 1/\beta$ and energy $H$
it happens to have a quite interesting geometry, and in fact this is the mathematics underlying thermodynamics[^2]
  or entropy 

[^2]: Thermodynamics studies the integration of differential 1-forms (heat and work) over paths in the macrospace.

The mysterious quantities like entropy and heat capacity are properties of a macrostate. This much is uncontroversial, but the more striking point that Jaynes makes is that the macrostate is a belief state. As such, entropy is not really a property of the world, so much as a property of an ideal agent's belief about the world[^3].
    **(4)**, the parameters of the macrostate, $(\beta, V)$ bear a very complicated relationship to the parameters of the microstate (the positions and momenta of the particles). It's not like the microstate is also a pair of two numbers, for which $\beta$ is the mean of one, and $V$ the mean of the other. Relatedly, you only get a distribution from the pair $(\beta, V)$ together, not one distribution from $\beta$ and one from $V$. This point is **not** specific to statistical mechanics.

[^3]: The usual objection is that evidently measurable physical properties like heat capacity then depend on the knowledge of an agent, and Jaynes' response is that this is true. For equilibrium distributions of a physical system with many degrees of freedom, this belief state is extremely concentrated at a single point, and identical between agents, but for small systems, an agent's information can and does matter. I recommend Caticha's book for more details about this debate.

# The Mind Projection Fallacy

This view of 
  fits into a larger picture of how probability theory is the right tool for handling the incomplete information that science inevitably involves, a vision laid out in his posthumously published book "Probability Theory: The Logic of Science".


<!-- The book is partly didactic, partly a manifesto, and partly a history of why Jaynes' way of using probability, broadly "Bayesianism" fell out of favor in physics. The answer to the last part is that a different philosophy of statistics, frequentism, was adopted in biology and elsewhere, and became dominant in the 20th century. -->

*The Logic of Science* is peppered with scathing but entertaining tirades against frequentism, and its mathematically brilliant but apparently unpleasant hero, Ronald Fisher. The meat of these critiques are examples of where the frequentist method fails or is simply not applicable, in contrast to the Bayesian approach, which Jaynes vigorously argues is correct by construction.

The real issue, however, is a conceptual one. In Bayesianism, distributions are a way to describe a scientist's belief about the state of the world. This is a belief, not a certainty, because a scientist practically never has complete information. By contrast, in frequentism, distributions describe frequencies of events in the world.

For Jaynes, conceiving of probabilities are things in the world is the result of the "mind projection fallacy". A good example is a stochastic process, like Brownian motion, which describes, among other things, the movement of a particle in a fluid. As shown in the figure, the particle's trajectory jitters apparently randomly. But this randomness, in the "Jaynesian" picture, is not a property of the world. Rather, the real particle moves, if erratically, totally deterministically. The stochasticity is the scientist's incomplete knowledge, since they cannot measure the positions of all the atoms which are bumping into the particle and causing it to jitter. 

<!-- Similarly, when you describe a process as stochastic, like the Brownian motion of a particle in a fluid, there is no stochasticity in the world, but rather an effective description of the unknown collisions of atoms with the particle. If you knew the positions and velocities of all the atoms in the fluid, the stochasticity would disappear. -->

In the same way, to say that it is equally probable that a coin lands heads or tails is a statement both about the coin and also your knowledge; you really mean that the sorts of information you have to hand, like watching the toss, have no influence on your belief about the outcome. In viewing randomness as a property of the coin, not the person modeling the coin, you have "projected" a property of your mind into the world. 

Of course, the most glaring example of the mind projection fallacy comes from the history of statistical mechanics. The idea that heat corresponds to the flow of a "caloric" fluid is a perfect example of how an entity in the macrospace, that is the belief space of an agent, has been mistaken for a thing in the physical world. 

In Jaynes' vision of statistical mechanics, the macrostate is not an abbreviated description of the microstate, or in any way a description of the world. If you knew the microstate, the macrostate would be irrelevant. The point is that the macrostate exists to describe an idealized observer who does not know the microstate. 
  

## 

The moral of statistical mechanics - at least Jaynes' interpretation - is that the high level description is a description of agents' belief distributions, while the low level description is the actual world.

It is therefore a category error to look for the physical basis of a macrostate, or to think that a macrostate is a summary statistic of a microstate.

This story presents an obvious moral for the analogous high and low level descriptions of the world that, [as we have seen](), are at the crux of AI and interpretability. Could it be the case that the high level description is not

If so, symbolic AI commits Jaynes' mind projection fallacy, which of course is the same thing as Ryle's category error. 

  Much as you shouldn't search in Miama for the residence of the average taxpayer, you shouldn't search in the world for the entropy of a system or the fluid that transfers heat.














From Jaynes' perspective, trying to search for macrostate properties in the "microspace" is a category error, precisely the mind projection fallacy. A famous historical example of this was the attempt to understand heat in terms of the transfer of a "caloric" fluid, something which presumably existed in the physical world. 
    example of mind projection would be to treat the entropy as a property of a microstate, and attempt to infer the entropy of a particular configuration of a system. This is a category error.

How does this all relate to interpretability and AI? The idea is to approach interpretability in the spirit of statistical mechanics: the manifest image lives not in world, but in the space of beliefs of an agent interacting with the world. I'll call this *the Belief Hypothesis*.

somewhere:
Indeed, from the "Jaynesian" perspective, statistical mechanics is a very simple case of a Bayesian agent. The agent receives no data, takes no actions, and is only interested in a stationary belief. For these reasons, in the case of statistical mechanics, the macrospace is not only a useful concept, but something that can be explored with mathematical precision. One can calculate expectations with respect to the equilibrium distribution for lots of interesting (though still idealized) physical systems, and this is the real triumph of statistical mechanics. 

The analogous belief space in the case of a Bayesian RL agent is well beyond this sort of analytic characterization, but

Call this the Belief Hypothesis. One consequence of the Belief Hypothesis is that it is a category error to model an agent as trying to infer the manifest image from sensory data, simply because the manifest image is not the latent state of the world. Rather, the manifest image describes the distribution over world states (microstates, in the physical language) that an agent has. 

or: The alternative to the Belief Hypothesis is that the state of world as described by the manifest image is a latent variable, so that a full specification of the world requires $M$

or: Contrast this with the typical way we think about AI. There, the manifest image is a latent description of the world, and an agent (artificial or otherwise) is trying to infer it from sensory data. For example, 
  the stability of an archway, or 
  From the perspective of the Belief Hypothesis, this is a category error.

so if you describe a room having a table
  you are really making a statement about an agent's belief.
  This belief does of course depend on the state of the world, but 
  
  also: the idea that the variable isn't quite a latent variable in the specification of the world - it's a parametrization of a belief about the world (a posterior path belief, i guess?)

if true: crazy to infer manifest image:
As for (5), what would a confusion of microstate and macrostate look like? Certainly, if a scene graph is a description of a macrostate, it is a category error to model an agent as performing inference to obtain a distribution over scene graphs - each scene graph is itself a description of an agent's belief distribution. One of my misgivings about symbolic AI, especially in its early incarnations, is that it often assumes that certain objects (scene graphs, phonological structure, plans, algorithms, concepts) are (proxies for) a microstate, and tries to infer (or worse, deterministically obtain them) from input data. But if they actually live in the macrostate, this commits something like the mind projection fallacy. For instance, I don't think that it is obvious that a syntactic and phonological description of a sentence is really a description of an acoustic signal, so much as a description of a *part* of an agent's belief state after hearing that signal.













## Thermodynamics

A *macrostate* is a distribution over microstates. You should imagine these macrostates as living in a different space to microstates: the space where each point in the space is itself a whole distribution over microstates. Call this macrospace (my coinage).

We can also consider the subspace of macrospace where distributions are of the form of canonical ensembles, i.e. $p(s) \propto e^{-\beta H(s)}$. Call this the equilibrium macrospace. Points (i.e. canonical distributions) in equilibrium macrospace are determined by the (expected) energy or alternatively by $\beta$ (as well as by a small number of other parameters like volume of the system, which I haven't mentioned). 

Thermodynamics is the study of (equilibrium) macrospace. It turns out that properties of the macrospace obtained from reasonably simple physical models of e.g. a crystal, correspond to experimentally measurable quantities. For example, heat capacity (in the experimental sense of the amount of heat needed to change temperature ) is the derivative of expected energy with respect to the reciprocal of $\beta$.

## What is specific here to statistical physics

It's useful to separate out the parts of this story which are general to other domains from the ones which are very specific to equilibrium statistical mechanics.

**(1))**, the macrospace of equilibrium statistical mechanics is a low-dimensional manifold: a point in macrospace is determined by $\beta$ and $V$, the (expected) volume of the system (and maybe a small set of other parameters, depending on the setting)[^2]. This low-dimensional setting is entirely specific to the setting of equilibrium statistical mechanics.

[^2]: Alternatively a point could be determined by say $(H_2, V)$. This is just a different choice of coordinates on the manifold.

**(2)**, objectivity. The macrostate depends on the information a given agent has, so is *observer dependent*. In the context of statistical mechanics however, every agent has essentially the same information, since data about the positions of atoms is not available. Moreover, the distribution is very peaked and all microstates in the typical set of the macrostate give rise to essentially the same experimental predictions. This "effective objectivity" is specific to the setting of equilibrium statistical mechanics.

**(3)**, for various simple physical systems (a physical system here means a choice of microspace and energy function $H$), the distribution is actually analytically calculable. (For example, the canonical ensemble of a harmonic oscillator is just a Gaussian distribution.) This too is entirely specific to the setting of equilibrium statistical mechanics.



**(5)**, macrostate variables like $\beta$ are not microstate variables. It would be a mistake to think that we're inferring the "true" value of $\beta$ or of the entropy based on our incomplete knowledge of the system. Rather, $\beta$ (along with $V$, etc), represents our uncertainty. Again, this point is not specific to statistical mechanics. On this note, Jaynes' coins the *mind projection fallacy* to describe the mistake of viewing a property of a belief state as a property of the real world, like viewing the randomness of a toin coss as a property of the world rather than of an agent's information. 




























## Generalizing beyond physics

Among the benefits of this Bayesian framing of the problem is a natural generalization beyond physics.

### A Bayesian view of cognition

The obvious way to model the cognition of a person (or animal) at a computational level of description is as a Bayesian agent, constantly receiving observations (sensory data) and producing actions (e.g. muscle movements). Viewed in this way, an agent is a distribution $p(o,a)$ ($o$ for observation, $a$ for action), or rather the conditional distribution $p(a|o)$ this joint distribution implies. (Taking time into account properly, $o$ and $a$ should be time varying, and $a$ at time $t$ should depend on $o$ at all previous times. I gloss over this, but over course it is an important detail). Graphically:

```mermaid
graph LR

D((Observation)) --- A((Action))
```

This distribution naturally factors as:


```mermaid
graph LR

D((Observation)) --- B((State)) --- A((Action))
```

That is, an agent's actions depend on observations, but only insofar as the observations inform the agent about the state of the world. If you already knew the exact state of the world (at a given time), no further sensory data would change your actions.

This factorization is the driving idea of symbolic AI. In linguistics, for example, it is imagined that a human decodes an acoustic signal (e.g. the signal corresponding to "Where is the train station?") into semantic information (via a series of intermediate layers: phonology, syntax, etc) and then uses this information to produce an action (e.g. answering the question with "Around the corner"). For vision, one imagines that an agent uses visual data to construct something like a scene graph, which serves as a proxy for the state of the world, and uses that to do things like catching a ball.



### Macrostates and microstates

The physical distinction between macrostate and microstate is useful in the context of Bayesian agents.

The factorizing variable which is called the `State` above really has to be the microstate, i.e. the physical state of the world. Of course, no agent will ever recover this from data, but nor do they have to; the point is only that this is the factorizing variable: *if* they knew it, observations would not change their beliefs (at a given time).

The macrostate on the other hand is the agent's belief state, which like the microstate, varies over time.

By the way, statistical mechanics is really a special case of the above picture, where the action is to calculate some expectation (e.g. the expected energy), the observation is nothing (in statistical mechanics, we only use a prior), the state is the microstate, the belief state is the canonical ensemble, and the agent is the scientist.

## An interesting idea

In the case of statistical physics, intuitive physical variables like temperature (which is $1/\beta$), entropy change, energy, heat capacity and so on turn out to be properties of the macrostate, not the microstate.

What you might then wonder is whether the rich ontology that makes up the world as we encounter it (e.g. physical objects like tables, trees, animals, concepts like particular historical events, languages, the topic of every wikipedia article, etc) should actually be understood as "living" in the macrospace, i.e. the space of belief distributions that we obtain from our incomplete knowledge of the microstate of the world, rather than in the microspace per se.

For example, stepping into Washington square park, you will see various buildings, a waterfall, will hear jazz, see stands selling art, etc. In short, there is a "scene graph" containing a range of concrete and abstract objects, with various properties, related to each other in various ways. The idea is that all of these things jointly (together with everything else I know about) describe my macrostate, rather than the world's microstate. I'll use "scene graph" to describe this kind of structured description of an entire macrostate, for lack of a better term.


### Points (1)-(5)

How would this idea play out in light of points (1)-(5)?

Re. (1) and (3), the belief state of a complicated agent (like a person) need be neither a low dimensional manifold as in statistical mechanics nor remotely calculable analytically. So you could imagine that the macrospace here has very complex structure, enough to correspond to the rich ontology of the world.

Re. (4), the point of note is that the objects in a scene graph describing the macrostate are not themselves necessarily descriptions of parts of the microstate. So it isn't as if an object in the scene graph like the jazz band in the park corresponds to a spatially (and temporally) local collection of atoms in the microstate. The Ship of Theseus thought experiment could be understood broadly as about this point: you shouldn't consider a concept in the world like a ship too literally as a bunch of atoms, even though this might hold good approximately for some physical objects.
   
Re (2), data matters in this setting unlike in statistical mechanics, so that macrostates - belief states - are deeply dependent on what the agent experiences. This means that the structure of one agent's macrospace need not be the same as another's; my concept of what a cat is might not align with yours. But while agents do not receive exactly the same data, they receive data that is distributed in similar ways, so one might expect that their macrospaces are similar in some sense. 



### further

dichotomy error: intuition that the physical attributes of a sofa live in the microspace, but the style etc live in the macrospace. wrong: both live in the macrospace

uncertainty about the manifest image reduces to the manifest image: Join


<!-- 
Note that the possible belief states of an agent (i.e. the macrospace) need not be anything like what is encountered in equilibrium statistical mechanics; for one thing, the information and constraints are totally different. An agent has on-going  -->

<!-- , or derivatives of them. And the physical quantity of entropy (one can measure changes in entropy) is of course the same (up to units) as the information entropy of the distribution. This is (partly) what makes it possible to connect experimental measurements of macroscopic systems (i.e. with a huge number of particles) to theoretical predictions; for simple physical systems like a harmonic oscillator or an ideal gas, one can actually write an analytic solution for $p(s)$ and then derive heat capacity etc by taking derivatives. -->


<!-- one therefore really can write code that says things like "animate objects respawn when killed"

In nature, the only really fundamental properties are physical laws; you don't have laws like "animate objects respawn". 
   There are laws like the Pauli exclusion principle (no two fermions in the same state), but no laws like "

 -->



  
  
  
  
  

<!-- The remarkable thing about statistical mechanics is that it starts with a physical description of the world in terms of an [intractably large](https://en.wikipedia.org/wiki/Avogadro_constant) collection of particles, and ends up with an *effective* theory of some small set of variables: thermodynamics.

It's not uncommon for people to have a hunch that there is some insight here about levels of abstraction that could be relevant to other sciences (particularly neuroscience, economics or cognitive science), but doing this correctly is not straightforward.

What follows is a (very high level) overview of how (equilibrium) statistical mechanics works, and some opinions about what it elucidates re. cognition.

In a [well-known paper](https://bayes.wustl.edu/etj/articles/theory.1.pdf), E.T. Jaynes argued for the viewpoint (subsequently developed very clearly in Ariel Caticha's [book](https://www.arielcaticha.com/my-book-entropic-physics)) that statistical mechanics is an application of general purpose Bayesian principles to otherwise non-probabilistic physics[^1]. This is a natural perspective to take in this context.

[^1]: This isn't the way statistical physics is typically presented in textbooks, partly for historical reasons and partly because people often raise conceptual objections (again see Caticha's book for discussion). -->

<!-- ## Going from low level (microstate) to high level (macrostate)

The details of the Bayesian approach to statistical mechanics are subtle, and the Caticha book takes care to get things right. I instead opt to be handwavy. -->





























todo: merge with stat-mech

issues:
    form vs content would motivate manifest image more nicely, but runs against the grain somehow
    i'm not explaining how ryle's category error IS the mind projection fallacy: actually there is some conceptual friction here that's getting me stuck:
        like average taxpayer, the thinking mind is an effective object: i.e. any statement about the mind is a statistical statement. e.g. "he realized that the keys can't be in the trunk" is really a statement that takes wide scope over the world
        answer: i think it's just diagonal. manifest image objects are not in scientific image (that would be category error), and intelligence is one such manifest image object (not-clockwork)
    what is the point of the video game example?

note: horse isn't a concept that can be defined on the microstate

plan:
    mind projection
    mind projection is a concrete example of Ryle's category error (monad type error)
    bayesian mind
    manifest image: motivate with translation and spiderman.
    ask: how do these things relate to physical world?
    One answer: the RPG hypothesis:
        manifest = scientific
        locality 
        essential stats, like intelligence and charisma
    Symbolic AI understands the relationship the same way the video game does. For instance: Washington Square Park
    symbolic AI is the idea that this is a latent variable 
        there, the driving metaphor is of inference of the latent variable.
            Historically, parsing and interpreting
            At a technical level, these are compatible: probabilistic programs
        In either case, symbolic AI 
            is premised on the idea that the manifest image is a description of the world: are we committing the mind projection fallacy?
            category error: 

    next: the alternative to rpg hypothesis:
        stat mech example

    next: 
        essentialism

somewhere: end to end is a feature, not a bug: perhaps at the head of the dichotomy section


Hofstadter isomorphism quote

mind projection is Ryle's category error

symbolic AI operates on the Mario view of the world

coin: The RPG hypothesis

These dichotomies are reminiscent of a particularly virulent criticism of LLMs, that they are “mere” next-word predicting machines. This is an idea that has filtered into the lay understanding of modern AI; a 2025 article in the New Yorker states confidently that “Large language models like ChatGPT don’t “think” in the human sense—when you ask ChatGPT a question, it draws from the data sets it has been trained on and builds an answer based on predictable word patterns.” The appeal is to intuition: how could mere next word prediction give rise to intelligence? How could clockwork give rise to not-clockwork?

Sticking to the dualist intuition about the mind gives rise to two possible conclusion. Either there is a secret sauce in the brain, or — worse luck yet — its absence means that we aren’t really thinking at all. These two alternatively repeat themselves when it comes to the contemporary AI discourse: either the LLM is really a good old fashioned logical reasoner in disguise or it is a cheap trick. The former leads to interpretability research where the goal is to extract the "real" symbolic model hiding in the weights of the neural network. The latter leads to work like the now famous stochastic parrots paper. To me, these diametrically opposite conclusions seem wrong in basically the same way.



a red robin, the true sound of a note, the noumenon

    the bayesian thing: latent variable confused with variable in the world:
        you've been pursuing this since 2017 at least

        the complex thing: the nounemal sound of the music layered with context:
            try to model the essence of this idea: 
                something about entanglement with whole world:

            the global thing: 
                a person's knowledge of a giraffe
                belief about the world depends on everything

                person's self depending on whole history of everything that person has experienced, no summary statistic


the argument
    is that the world is not just a more complex analog of the Mario world, in which a latent data structure underlies the pixels on the screen. Instead, the only latent structure in the world is what physics describes (fields governed by a Lagrangian)

    The manifest image is not "out there in the world". 

--



# 

<!-- Mind projection is an example of Ryle's category error -->

<!-- The world doesn't call to a random number generator when you flip a coin. -->

<!-- The mind projection fallacy is responsible for the frequentist world view, is Jaynes' point, since it results in probabilities having to be viewed as things in the world. To make this make sense, you have to interpret them as frequencies, so that a statement about the probability of a coin landing heads really is a statement about the physical world. His thesis is that this leads to hopeless contradiction and murky ill-motivated methods. This in contrast to the lucid clarity and simplicity of Bayesian probability, Jaynes happily reports, in a verdict that has aged pretty well, all things considered. -->

# The manifest image
    At a first impression, the AI landscape half a century after The Concept of Mind has given Ryle the final say. Instead of dividing a hard problem into many easier subparts,  a system like a large language model is one impenetrable monolith which ingests text as input and divulges it as output. Nor can you reach into the machine and find the software, in the sense of a database of facts about the world, rules of grammar for English, or instructions on how to be politely deferential to users.

    These rapid developments have not left scientists in the state of zen calm that Ryle might have hoped. The true believers in symbolic AI were never going to get on-board with a project entirely anathema to their principles, but what is more surprising are the views of the people actually working on LLMs.  A standard introductory waltz, repeated in hundreds of papers and talks begins by observing the truth universally acknowledged that modern AI is a black box, the inner workings of which remain opaque.

    Interpretability is the name typically given to the project of opening the black box. The implication, presumably, is that if we prised the box open, we would see a system of logical rules and mechanisms. Rules like “if you see a sentence ending with ‘?’, it is a question”. Or, if you see a striped black and white horse, it’s a zebra. Symbolic AI is dead, but its convictions about the software of the mind live on in this pursuit of interpretability.

    A detailed, and impressive example of this kind of work can be found here: https://already-clean.goodfire.com/.

It isn't a surprise that neural nets are so vexing to so many people, and inspire so many attempts at interpretation. The whole approach, tracing back to connectionism and behaviorism, eschews the abstractions that populate our intuitive description of the mind. 


All sorts of other abstractions inhabit the world, like the plot of Harry Potter, the history of Poland, and the meaning of 
    saudaje

At the root of any attempt to understand the mind, or to understand a neural net, is the question of how the manifest image and scientific image relate. 

The challenge, in making the Bayesian approach to cognition (or any symbolic approach) precise is to understand how the manifest image relates to the scientific image.

[^1]: I am mindful that terms like these have baggage, and I don't claim to be using them how they are used in the philosophy literature.

To see what I mean by this, it is instructive to consider the example of playing a computer game, a setting where we can be precise about the manifest and scientific image. Below is a screenshot from Neverwinter Nights, which I liked playing as a kid.

![Neverwinter Nights](images/neverwinter-nights.png)

Curiously, this Bayesian view of cognition was inspired by Jaynes, who understood that IMPORT
But Jaynes' wariness of the mind projection fallacy has not

The concern is that a confusion has been made in delineating between...import

example of mind projection that would be useful here:
    color?

cs provides a candidate approach for what the manifest image is: semantics, literally

    perhaps: hofstadter and translation. world of abstract objects. 
this has to come before the mario stuff: perhaps should be a whole article, starting with "what is the world made of"
good: a good way of capturing what is in the manifest image is through translation, in the hofstaderian sense: 
    change in form that leaves something invariant. 
the self
the second world war
spider man
    Each time you do this, you are invoking an abstract content that remains invariant under the change of form. For instance, when you translate Harry Potter from English to Quechua, the sequence of characters changes, but the story
    spiderman

the simplest mind projection fallacy: physical objects as clumps of atoms: a simple isomorphism, that is local.


species is a good example

perhaps i need to do examples from the other article, namely: hungarian is the canonical language


scene graph inference

In the real world
    slippery, like ship of Theseus.
    In the game world, there is no such problem. If the `type` entry of an object says `ship`, it's a ship.



To play the game well, therefore, an agent, whether human or AI, has to infer the state of the world, in    
    the loop, and 
any successful strategy must factor through this one
In this case, I think it is correct to say that the system is, in effect, inferring the state of the world, in the general vein of the above JSON description, from the input, and reasoning in terms of that description to take actions. 

        manifest image is a sufficient statistic for just about any task here
        a mind whose goal is to play Mario
            must deal with the game at the level of the manifest image: the objects
                Any successful approach that deals directly with the pixels is implicitly
                    It is true that inside the neural net, there is a program you can extract.
            If you want to model an agent that observes images like the one shown here and takes actions in this world, then indeed, the Bayesian approach is to attempt to *infer* the scene graph from the image. In this artificial world, there is no question about the generative model that produces the data; that is, there is no question that the positions and properties of the objects are the latent state of the world.


form and content: a way in which manifest image and scientific image relate

in order to play a game
understand the state of the world 





Unknown world - data - belief - ...




It seems intuitive that the state of the world is objects, rules, events, so on
    identity
or an example that comes with a picture

manifest image vs scientific image 

comes down to their relationship

It is maybe fitting that 
    the project to take this idea of Jaynes seriously 
    risks running into the mind projection fallacy, that he is 
In turning this vision into a scientific project for understanding the mind, or an engineering
    the danger of the mind projection fallacy  
In particular, the world



need be bayesian

This kind of Bayesian approach naturally extends the symbolic approach to intelligence (natural and artificial), in which the mind is a program that "reads in" the world and "writes out" actions. 








One of the central analogies that has inspired answers to this question is of software that parses and interprets data. A motivating example to have in mind is a program which reads in a text file like the following:

```json
{
    "measurements": [
        {
            "type": "temperature",
            "units": "Fahrenheit",
            "value": 70,
            "timestamp": "2026-01-01T00:00:00Z"
        },
        ...
    ]
}
```

with the goal of checking if the temperature ever exceeds 40 Celsius. The program would *parse* the characters of the file to obtain the JSON, loop over the measurements extracting the temperatures, convert each to Celsius, and check if any exceed 40. It would then write the answer to a file.

parsing: essentially a local and straightforward operation that doesn't require any knowledge of the world state.

The analogy from such a program to the mind is as follows: the input is the sensory data (sights, sounds, etc) available to a person. The output is the actions taken by the person (e.g. muscle movements). Parsing is the 
    clumping of e.g. visual data into shapes and objects (or of an acoustic signal into phonemes, then words). The extraction of information 
    syntax and semantics: semantics in mathematical logic: think on this



# Jaynes and Bayesian view of the mind


<!-- One important feature of this pipeline in the context of cognition, which was understood by Edwin Jaynes (on which more later) is that it is necessarily probabilistic. Sensory data is incomplete and to work out what is going on in the world, the mind needs to perform *inference*.  -->

Jaynes' view of probability theory as a logic for dealing with incomplete information suggests a natural application: describing a person. A person receives a constant stream of sights, sounds and other sensations, and integrates this incomplete information into a belief about the outside world.

This kind of Bayesian view of the mind, which was already apparent to Jaynes, has since developed into a subfield of cognitive science. Vision and auditory processing are natural examples, where the challenge is to describe how a person takes the physically generated signals coming from their eyes and ears and construct a belief about what things are in the world, where, moving in what directions, with what mass, and so on.  In this case, the idea is that the agent's prior and likelihood correpsond to a forward model of graphics or acoustics: they have a notion of how a particular configuration of objects in the world would be rendered light landing on the retina, or how a particular event would create sound waves, and they invert this to obtain a posterior distribution over objects. 

Diagramatically, a full picture of an agent in their environment might look as follows:

```mermaid
flowchart LR

  subgraph Agent[ Agent ]
    direction TB
    subgraph PF[Inference]
        direction LR
        AgentSub2{Model of world}
    end
    subgraph CA[Policy]
        direction LR
        AgentSub3{Model of world}
    end
    PF -->|Belief| CA
  end

  S{{State}} --> O{{Observation}}
  O --> PF
  CA --> S2{{Action}}
  S2 --> S
```

The diagram should be understood dynamically: at each time point, the world "produces" an observation, which the agent takes and uses to infer a belief state (a distribution over the state of the world up to this point). Following a policy, the agent produces actions as a function of this belief, which in turn shape the future state of the world. This Bayesian view of the mind is a special case of a more general quest to understand intelligence by analogy to software. 



Symbolic AI - of which the Bayesian approach certainly is an instance - envisions intelligence as doing the same thing. The analogue of the text file is the sensory data (sights, sounds, etc) available to a person. The analogue of the output file is the actions taken by the person (e.g. muscle movements). And most importantly, the analogue of the JSON is the state of the outside world.

The subtle part of this research program, and where the mind projection fallacy looms large, is to be clear about what is in the world, and what is in our description of it.

## What is the world made of?

The input is pixels on the screen
    NOTE: this is sufficient: i don't need to say that the input is the lightwaves, because why? formalize why!!
    you know that the information you want is just the game state. 


Researchers have embraced Jaynes'
    but 
mind projection here? yes, how?

or: infers the state of the world, but what is that state? -->

<!-- A good example is the Bayesian approach to vision (and the AI problem of interpreting an image) discussed above. Here, the mind is the Bayesian agent, and the data is the signal from the retina (or perhaps the pixels of an image). -->
<!-- The unknown $\theta$ consists of the objects in the world (see figure TODO). -->




is that there is a world *out there*, and in the process of accomplishing its goals, an agent needs to infer what (part of it) is like. Making this symbolic view precise requires clarity about what this
    latent variable is.




What I have in mind specifically when talking about the manifest image is the sort of representation that 1970s symbolic AI had in mind. Suppose you want to describe the scene a person sees and hears when they walk around Washington Square Park. Picture the world state (in the manifest image) as something like a JSON file:




todo:
You might need a more sophisticated description language of course, 

This JSON representation of the manifest image emphasizes that it is "object oriented", or as it were, local. The greenness of a tree is a property of that object: it doesn't depend on any other objects in the world.
(Beliefs, on the other hand, need not be local. If you have partial information about the world, then certainly your belief about the color of the tree could depend on other objects in the world, like the reflection of the tree in a puddle, or a friend describing the color to you.)

I imagine that most people, if pressed, would say that perception works by taking sensory data and reconstructing something like the JSON object above, a scene graph of the things in the world, in the spirit of the manifest image.

But have we committed the mind projection fallacy here? Is the manifest image really a description of the latent state of the world, or is it a description of something else, perhaps an agent's model of the world?







<!-- 
This problem is really hard. When interpretability research is applied to problems with a precise specification, one can find the algorithm that it must be doing. 
    For instance, a series of 
    nice papers study how neural nets learn to solve modular arithmetic problems, and find an answer that bears the natural structure of the problem (irreducible representations) -->


# Mario, and realism

joint distribution with local structure: the probabilistic statement is that there's a joint distribution such that the marginal over observations is correct

What does it mean to say that the manifest image is or is not a latent variable in the description of the world?

There is a useful example to keep in mind here, which is the way these concepts play out in a video game. Picture Mario, to be concrete:


![Mario](images/mario.png)


<!-- ```json
{
    "objects": [
        {
            "type": "cactus",
            "color": "green"
            "position": [10, 10]
        },
    "Mario": {
        "position": [10, 11],
        "type": "agent",
        "velocity": [0, 0],
        "health": 100,
        "inventory": ["mushroom", "star"],
        "power": "small",
        "jump": true,
        "crouch": false,
        "facing": "right",
    }
    ]
}
``` -->


Is the real world a more complex version of Mario, with a similar latent description in terms of familiar objects, concepts and properties? This is the assumption underlying Good Old Fashioned AI, and to some extent, modern interpretability research.

The idea is that the manifest image is defined in a hierarchical way from the scientific image. A ship is made of out 
    Abstract concepts like 
        are similarly built up in 

Note that computers exhibit this kind of hierarchical structure. Complicated ideas
    compile into simpler ones and so on, grounding out 

Supposing that this is true,
  it is natural to assume that agents are similarly hierarchical in their understanding of the world. 

In vision, for example, one 
        a dog by identifying lines and edges, then more complex features, eyes, ears, paws. Eventually
    In language, one takes the acoustic signal and segments it phonetically, identifies phonemes, morphemes, then words, then phrases, parses sentences, evaluates
    One can build toy versions of both of these processes, but it is worth noting that in half a century of effort, 
        no system of this kind has been built which even suggests the possibility of being extended into something resembling human behavior.

The relationship of the manifest image to the scientific image is a philosophical question, but AI, and in particular interpretability research, operationalizes it: in order to have a sense of what is inside the "black box" of a neural network, you need to specify what is in the world.

A respect for the pernicious slipperiness of the mind projection fallacy is not something the field of symbolic AI has inherited from Jaynes. 







It is also the worldview implicit in belief systems like astrology. 

For example, 
    This only makes sense if the manifest image 
        so that rules like 
            can be "implemented", as it were, by the world.



I think this Mario example illustrates how most people think about the relationship between the manifest image and the scientific image in the real world. 
   
    type of animal


define reality of manifest image: belief can always be factorized

This kind of view of the world is what I would call "essentialism"
    that is another term with baggage, so the comments about 
        in [] apply.

astrology
astrology: for these rules to even be definable, the real world has to work like Mario, where the manifest image is the true description of the world, not an emergent one.
A theme of scientific progress is the repudiation of this worldview. Take evolution, for instance. The really controversial 
    was that it showed a way in which the species of the world are not a
        hardcoded 
            but emerge
        Rerunning the world might produce a similar distribution of species, but different specifics.
    that the delineation between species is a function not just of the world, but the human understanding of it:
        on the timescale of human civilization, and at 
            horses make sense as an abstract category

Scientific progress tends to be anti-essentialist, in the sense of slowly hacking away at this view. The theory of evolution was so destabilizing because it showed that species were not part of the fundamental description of the world. Put it this way: if you were to write a computer program that exactly simulated the real world, no part of it would involve a list of all the species.
    Worse, it isn't even clear how to make such a list:
        the delineations depend on the human understanding of the world, 

Similarly, it became increasingly clear, as people understood the outline of the structure of cells and their contents, that a computer program simulating the world would not and could not specially demarcate which objects are alive. You might say that 
    not a natural kind concept.

This isn't to say that being alive, or being a horse are somehow not real properties, in the sense that matters. Obviously people have no problem on agreeing which objects satisfy either, in a lot of cases. But it does have implications for how the mind might work.



  
or: the litmus test of reality









# or babyai



This assumption that the scene graph is a description of the unknown state of the world is where the mind projection fallacy is lurking. 

To get a sense of this, it's useful to consider the world depicted here (and coded up here[todo: link]). This is a toy example used for RL research. By design, the world consists of a scene graph: objects with properties like color, relationships (this key opens that door), walls, rules about how you can move (not through walls), and so on. So we can say with confidence that if your goal is to answer questions or take actions, then the optimal approach is to infer the state of the world, and then take actions based on that. Any other approach, like learning a function 
    will at best reduce to the above, and at worst be wrong.

As discussed, the real world, like babyAI, has an analogous notion of a scene graph (objects have properties like position, size, orientation, color, texture, weight, and so on, and relations to other objects like above, below, inside, etc). But is this really a description of the state of the world, or an effective, perhaps conventional, description of an agent's model of the world?
    what's the alternative?

    effectiveness with variational inference: i.e. we do approximate inference with a factorized model, or we do exact inference but our model has factorization



### next: locality

objects are there, color is in the object, phoneme is in the sound, beauty is in a face

## False dichotomies 

fry and laurie psychologists

first the blue-gold dress illusion 

What is noteworthy about this illusion is not that people feel into two distinct groups, but that each group could not believe that the other 
They couldn't believe it because color seems like a property of the world, not of the observer. After all, most observers agree on the colors of the objects in the world. 

what you're seeing is not the true color, it's...

And then there's this 

example: accent: thinking you don't have an accent

    But why does it *seem* like your own accent is accent-free? 
        has qualia, if you like, and you confuse those qualia, which are in your mind, with a property of the world
        bishop hat

    "A robin's wings are not *actually* red, they merely appear red in the right light." redness as a property of the robin's wings

    no sensory detector for moisture: merely a 






































# mind projection cogsci

diagram one:

wrong:
(observation) -- |boundary| -- (scene graph) -|boundary| -- (action)


right:

(world) -- |boundary| -- (reconstructed observation) -- (scene graph) -|boundary| -- (action)
    | ---------------------------------------------------------- |



IDEA: we marginalize out uncertainty over the agent (from outside observer perspective) and this renormalizes the agent's belief about the world by accident