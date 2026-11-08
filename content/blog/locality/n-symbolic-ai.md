---
title: "The siren call of symbolic AI"
date: 2022-06-22T18:11:57+01:00
draft: True
description: "The siren call of symbolic AI"
series: "The Problem with Interpretability"
seriesOrder: "3"
---

<script type="text/javascript" async
  src="https://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML">
  MathJax.Hub.Config({
  tex2jax: {
    inlineMath: [['$','$'], ['\\(','\\)']],
    displayMath: [['$$','$$']],
    processEscapes: true,
    processEnvironments: true,
    skipTags: ['script', 'noscript', 'style', 'textarea', 'pre'],
    TeX: { equationNumbers: { autoNumber: "AMS" },
         extensions: ["AMSmath.js", "AMSsymbols.js"] }
  }
  });
  MathJax.Hub.Queue(function() {
    // Fix <code> tags after MathJax finishes running. This is a
    // hack to overcome a shortcoming of Markdown. Discussion at
    // https://github.com/mojombo/jekyll/issues/199
    var all = MathJax.Hub.getAllJax(), i;
    for(i = 0; i < all.length; i += 1) {
        all[i].SourceElement().parentNode.className += ' has-jax';
    }
  });

  MathJax.Hub.Config({
  // Autonumbering by mathjax
  TeX: { equationNumbers: { autoNumber: "AMS" } }
  });

</script>



An exemplary case is symbolic AI, the view of artificial intelligence that dominated among Ryle’s contemporaries throughout the sixties and seventies. Symbolic AI can be summed up in the motto: if brains are hardware, then minds are the software. The scientific project this motto implies is to uncover that software, and in so doing, to cleave the mathematical purity of the mind from the happenstance details of our biology.

Software is often compositional, or aims to be. That is, to solve a hard problem, you should reduce it to a collection of simpler ones, which can be solved and composed together. A calculator separates the task of calculating “3+4 + 8” into calculating “3+4=7” and then “15=7 + 8”, for example. This and other similar precepts are at the core of symbolic AI: reproduce a hard thing like thought by breaking it into its natural subparts. Linguistics plays a central role in this vision, knowledge of a language appearing as just the sort of mathematical object which is surely independent of the neurons of a brain. In this picture of the mind, language is compositional too; to understand a  sentence like “Big cats run fast”, you should understand “big cats” and “run fast” separately, before combining the corresponding meanings together .


---




This series is about how interpretability research is grounded in the intuitions of symbolic AI, and the category error at its root.  The goal in this section, therefore, is to paint a picture of what these intuitions are.

# The bridge

The key idea of symbolic AI is to borrow the principles from computer science that emerged to think about abstraction in the context of programs and apply it to cognition.

The key characteristic of Symbolic AI is that it takes its
    by analogy from computer science.

To illustrate what these principles are, consider a calculator program, which loads a string of symbols from a file, like "9 + 3" and prints "True" if it's prime, otherwise "False". 

A program that expresses this function from strings to strings can be broken down into parts:

diagram

First, the program needs to parse the string into a tree of symbols:

```
    9
   +  3
```

Then it evaluates it, to get a number: 12. At this point, it has gleaned the abstract object, a number, and can do the meat of the work, which is to check if it is prime.

The idea of symbolic AI is to treat a person's brain as hardware running programs not unlike the calculator above. The input, instead of a file, is a stream of sensory data. The output is motor movements. For instance, suppose we want to understand what happens when a person is asked a question like "Is it sunny outside?" and answers "Yes". First, the brain needs to parse the question into a grammatical representation; this requires several stages, that turn the acoustic signal into a series of abstract phonemes, then words, and then arrive at a grammatical structure for the sentence.

```
todo
```

This is then evaluated, to return a property that can be checked (the weather outside). At this point, the mind has a semantic representation of the question, and can consult its knowledge about the world. This is gathered from other sensory data (looking outside), following a similar pipeline of parsing and evaluation. Putting these together, an answer is obtained:

diagram

## probability

The analogy to software can sustain this development: with that in mind we can extend our calculator example to a probabilistic setting. Imagine, for instance, that the input file has been corrupted with noise. Then the program needs to solve an inverse problem, obtaining a belief distribution over possible files, which in turn leads to a belief distribution over possible evaluations. This uncertainty is propagated all the way through to the final answer.


## Boundaries

In both the calculator and the sketch of a cognitive system, the problem divides into a boundary part and a core. The boundary is extracting the information from the input (whether text file or acoustic/visual signal), and encoding that information again into an action. The core is the manipulation of the content.

When programming, the interesting stuff tends to happen in the core, not the boundaries, and this intuition seeps over to symbolic AI, where at least historically, one gets the impression that the task of extracting information from a sentence or visual scene is assumed to be basically straightforward, if fiddly work.

It is worth noting at this point that symbolic AI never got off the ground, in large part because the boundaries are not easy at all. 
Even something as apparently simple as extracting the phonemes from an acoustic signal, or the objects from a visual signal are riddled with conceptual difficulties in understanding what   

The boundary problem is so hard, in fact, that you might wonder if there is something wrong with this picture.

that sensory data (form) gets processed into information about the world (content). The real work then happens at the level of content. For instance, 
    in a program: boundaries versus the main part
    The journey from form to content (and back to form again) does not take center stage in symbolic AI: it is 
        (This is a telling sign of the category error that we will soon return to.)

take the analogy to the calculator program seriously

The way this relates to cognition is as follows. The brain is envisioned 

### jaynes

Cognition is a target for the practice of Bayesian statistics in two ways. First in the sense that an animal can be viewed as an unknown system mapping from input (sensory data) to output (actions), for which the goal of the scientist is to discover this mapping. Here the statistical problem takes the form of a regression, in which input-output pairs are the data, which help pin down the true mapping.

input - |?| - output
describe the prior, then extract the posterior by inference

    footnote: Probability Theory: The Logic of Science gestures at this second use of Bayesian stats. As a thought experiment to motivate Bayesian inference, Jaynes has the reader imagine they are trying to design a robot that transforms sensory data into a belief about the state of the world. 
        In *The Logic of Science*, he motivates his construction of the rules of Bayesian inference by having the reader imagine the task of building a robot that collects data and transforms it into coherent information about the world.





## Language


the relationship between sound and meaning is arbitrary, in the sense that once you have taken into account historical accident and
	morphological structure, the way a word sounds and what it means are independent.



A Bayesian perspective

Though it isn't traditionally associated with classical cognitive science and AI, I think the language of probability (graphical models and conditional independence assumptions in particular) provides a very useful framing.

To illustrate what that means, consider a classic example, the debate between Chomsky and Skinner over the nature of language understanding.

Skinner works from the premise that everything one can say about an agent's linguistic understanding is how it relates stimulus (data) to response (actions).

To be concrete, let's say that $I$ (short for *input*) is an acoustic signal corresponding to a natural language polar question (like "Were there sharks in the ocean before there were trees on land?"), and $O$ (short for *output*) is a boolean choice between "Yes" and "No". Our scientific interest is in characterizing the mapping from $I$ to $O$, which describes how humans are able to answer a huge variety of such questions, previously unheard. Our engineering interest is to replicate this ability in a computer.

We choose these sets as $I$ and $O$ for the sake of a concrete example, but if you are more abstractly inclined, imagine $I$ as all sensory data received by an agent over all time until the present, and $O$ as all future actions.

In probabilistic terms, such an agent is characterized by a joint distribution $p(I, O)$. (It might look more familiar to talk about a conditional $p(O|I)$ or a prior $p(I)$, but both can be obtained from $p(I,O)$).


There's a whole range of distributions of the form $p(I,O)$, each corresponding to a different possible model of human question answering behavior. Our goal is to specify a particular one that we think describes human behavior correctly. Note, in the spirit of Marr's levels of explanation, that it's a separate task to work out how an agent would actually approximate $p(O|I)$ or how that approximate inference algorithm is instantiated in the brain.

More graphically, we write $p(I,O)$ as

```mermaid
graph LR
    I((Input: Acoustic Signal)) --- O((Output  : Yes/No))
```

In the lingo, the diagram above denotes a *Markov random field* (MRF), which is a model specified by

$$ p(I,O) \propto f(I)f(O)f(I,O) $$



Chomsky does not find Skinner's approach of regarding an agent in terms of its input and output objectionable, in fact he takes it as a tautology that Skinner tries to elevate to a thesis. His distate for it is that it obviates the importance of structure such as the syntactic representation of a sentence.

For context, the (very bare bones) syntactic structure of a sentence like "Echo knows Narcissus" might look something like this:

```
           /\
          /  \  
         /    \
        /     /\
       /     /  \
      /     /    \
Narcissus knows Echo

```

If you think of these trees (which particular ones determined by a grammar) as living in a space `Syntax`, one can then write the following probabilistic model:


```mermaid
graph LR
    D((Acoustic Signal)) --- B((Syntax)) --- A((Yes/No))
```

Here, elements of `Syntax` are syntax trees, so that the MRF expresses the probability of a syntactic tree corresponding to an acoustic signal, and of a yes/no answer corresponding to a syntactic tree.

More precisely, this MRF defines a distribution

$$p(I,S,O) \propto f(I)f(S)f(O)f(I,S)f(S,O)$$

and such a joint distribution $p(I,O)$ can be recovered by marginalizing out $S$  (that is: $p(I,O) = \int_S p(I,S,O)$)

In the terminology of probability, we say that we have factorized the model such that `Acoustic Signal` and `Yes/No` are **conditionally independent** given `Syntax`.

Equivalently, we say that `Syntax` is a **sufficient statistic** for `Yes/No` given `Acoustic Signal`.

What does this factorization assumption imply? The really important thing to note is that not all distributions of the form

```mermaid
graph LR
    D((Acoustic Signal)) --- A((Yes/No))
```

can be expressed by marginalizing out `Syntax` from a distribution of the form:

```mermaid
graph LR
    D((Acoustic Signal)) --- B((Syntax)) --- A((Yes/No))
```

As an example of a distribution which cannot, consider the distribution in which all pairs of acoustic signals with low frequencies in their spectrum and "Yes" have the same probability.

This cannot be expressed in the factored model, because syntax trees (the denizens of `Syntax`) throw away acoustic information, so there's no way of requiring this relationship between `Acoustic Signal` and `Yes/No`.

Note that this factorization of $p(I,O)$ is not just the claim that *some* sufficient statistic like `Syntax` exists; it's always possible to choose a space $S$ such that

```mermaid
graph LR
    D((A)) --- B((S)) --- A((B))
```

spans the same space of possible distributions as

```mermaid
graph LR
    D((A)) --- A((B))
```

e.g. by letting $S$ by the Cartesian product of `A` and `B`. Rather, the substantive claim is that $S$ looks a certain way, in this case, that elements of `Syntax` are trees generated by a particular grammar. It is this that makes the factorization a real substantive claim.

At any rate, the intuition is that the factorization simplifies the problem by breaking it apart into two simpler questions: how sound and syntax relate, and how syntax and response relate. In other words, we can now put our focus into:

```mermaid
graph LR
    D((Acoustic Signal)) --- B((Syntax))
```

and

```mermaid
graph LR
    C((Syntax)) --- A((Yes/No))
```

The next natural step is to factorize each of these. For example:

```mermaid
graph LR
    D((Acoustic Signal)) --- B((Phonology)) --- A((Syntax))
```

where the phonological representation in `Phonology` is a sequence of *phonemes*, constrained by a different set of rules to the syntax.

This new conditional independence assumption rules out, among others, the distribution in which all pairs of a high pitch acoustic signal and a tree with an adjective have the same probability.


Another factorization to make is:

```mermaid
graph LR
    D((Syntax)) --- B((World)) --- A((Yes/No))
```

where `World` is the state of the world, i.e. the state of the system which produced all the sensory data the agent receives.

This says that the `Yes/No` answer depends on the syntax only insofar as the syntax is used to update the agent's information about the state of the world.

To give an example of the kinds of unreasonable distributions that the independence assumption rules out, a distribution in which all pairs of `Yes` and any tree with more than 4 nodes have the same probability, cannot now be defined. Unless, that is, precisely those trees correspond to some special state of the world, and we assume they do not.

Putting this all together, we have:

```mermaid
graph LR
    D((Acoustics)) --- B((Phonology)) --- C((Syntax)) --- E((World)) --- A((Yes/No))
```

One more conditional independency that is evident from this graph is between `Phonology` and `World` given `Syntax`.

This corresponds to a well-known observation, which is that the meaning of a linguistic utterance does not depend on the way it sounds (except via the way that the sound relates to the syntax). For instance, sentences with a similar phonology like "The lion desists" and "The ion exists" may well incur very different belief updates about the state of the world.

Another example of a similar point is that it is never the case in languages that words that bear a phonological relationship (like rhyming) systematically also bear a semantic relationship (like denoting similar things).

This lack of a systematic relationship is precisely a statement about independence.

In particular, it's a statement about *conditional* independence. Phonology and semantics are not truly independent - "fly" and "flying" mean similar things, but **conditional** on syntactic (and more specifically what's called morphological structure), phonology and meaning are independent.


## Generalizing this picture

It's obvious that an answer to a given question might depend on previous questions or statements, so really we want a picture more like:

```mermaid
graph LR
    D((Acoustic Signal 1)) --- B((Phonology 1)) --- C((Syntax 1)) --- E((World)) --- A((Yes/No))

    H((Acoustic Signal 2)) --- I((Phonology 2)) --- J((Syntax 2)) --- E((World))
```

where `Acoustic Signal 2` comes after `Acoustic Signal 1`. This MRF introduces even more conditional independence assumptions. In particular, `World` is a sufficient statistic for `Acoustic Signal 2` given `Acoustic Signal 1`.

As a justification of why this might be a reasonable claim, note that an agent should indeed gain information about what a future acoustic signal is from a current one, but probably only in terms of the information about the world it contains.

For example, if the first sentence is loud, we might expect the next one to be, but only because we infer, for example, that the speaker is angry and we know that this is likely to last until the next utterance.


We can also incorporate vision into the picture being built up here (and other sensory data), since the answer to the question might depend on something you see, e.g. "what color is the cat on your lap?"


```mermaid
graph LR
    X((Data)) --- D((Acoustic Signal)) --- B((Phonology)) --- C((Syntax)) --- E((World)) --- A((Yes/No))

    X --- H((Vision)) --- I((Scene Graph)) --- E((World))
```

Here, `Scene Graph` is a visual analog of `Syntax`, a sufficient statistic for visual in the form of a data structure representing the objects in the world.

Does the conditional independency of `Phonology` and `Scene Graph` given `World` make sense?

As an example, it rules out distributions in which all pairs of a phonological structure containing a /b/ phoneme, and scene graps containing a chair have the same probability, which seems sensible.

And it allows distributions in which precisely those phonological structures which correspond to sentences about chairs have higher probability than not of appearing with scene graphs containing chairs.

# Abstraction


The upshot is that whenever we want to abstract away from a low-level datum (like an acoustic signal or an action), we are invoking a latent variable and a conditional independence assumption.

For instance, it is totally natural to think of Harry Potter and the Philosopher's Stone not as a particular physical object, or even as a sequence of characters, but as a semantic object.

As a testament to the fact that we are comfortable with this, note that it seems uncontroversial to claim that this book in French is "the same" as the book in English. If a polyglot says they have read Harry Potter, we don't need to know in what language to understand what they mean.

And what this amounts to is the belief that there is a latent variable given which the sequence of characters of Harry Potter and the Philosopher's Stone in any two languages are conditionally independent.

```mermaid
graph LR
    X((English Harry Potter)) --- D((Content)) --- B((Spanish Harry Potter))
    J((Chinese Harry Potter)) --- D --- L((Amharic Harry Potter))
```

To put it more succinctly: to believe that translation is possible is to belief that semantic content is a sufficient statistic of the various written forms.


## Locality


... For this reason, we tend to assume that learning is hierarchical, with local inferences building on each other towards more and more abstract concepts. 
Imagine a baby crawling around an apartment, learning how to process the world.
We imagine that they start learning to identify edges, 
hmm
    corners, 
    hierarchical
    each thing is defined locally

Locality is one of those broad 

Locality requires some notion of distance - in physical settings this is distance in space. As an example, consider the Ising model:

Ising model  

The energy of a site is $E(s_i) = \sum_{(s_j) \in N(i)} s_i s_j$. This is a local property, in that it depends only on the site in question and its neighbors. (The total energy of the system is the sum of these local energies at each site)

By contrast, a global energy would be one where the energy of all sites depended on the energy of all other sites. Imagine, for example, an energy function that assigned 1 to all configurations with a prime number of spin ups, and otherwise minus 1.

ooh idea: cold phase pushes towards a global energy function, in the sense that you could have a global energy function


<!-- (As an aside on physics, it is conventional to consider not the density, but the negative log density, which is the energy, or in field theory contexts, the action. In that case, the point is that the energy is the sum, or integral of terms which only include neighbors. In a continuous setting, the terms with nearest neighbors become terms with gradients.) -->


Perception of the world is often assumed to be local in a similar sense. For instance, looking around the room you are in, you see a variety of objects, maybe a couch, a wall, etc. These have properties which are apparently local: the color of the wall can be determined by reference to the wall - it has nothing to do with the weight of the couch.

Similarly, when you hear an acoustic signal, for instance someone saying the word "cap", you recover a phonological representation, /cap/. 

The idea is that the phonetic form is a local property of this acoustic segment

Note that information about perception is not local in the same way. That is, whether you believe that the acoustic signal corresponded to a /p/ or /b/ could depend on whether you thought your interlocutor said "cap" or "cab", which might depend on whether the sentence they said, "I bought a cap(b)" was more plausible for a hat or a car. This might depend on everything you know about them. 

So the claim is merely that, in the world, there are various latent properties of objects which are local properties.


acoustic signal: /p/ is local.

The property of being alive is a local property of an animal.


## Mario

It is useful to turn to an example where the nature of the world is not subject to debate. A computer game, where the world is designed, provides this nicely. 

figure of baby ai

Here, if you are playing the game, 

This is a world of

From a player's perspective, the world is an array of pixels. But the latent structure 

the world is pixels, the representation is a scene graph (inferred by inverse graphics)

photo of the world - scene graph (visual genome)

Color: the color of the flower isn't a property of the world: why not? 

so where does the scene graph live? effective description of the agent: effective means as if real: like reification of a probabilistic thing: the object that would...
    thin about the replica trick: the effective theory of the material: the action doesn't describe any real system: rather, it is the effect of integrating over your uncertainty (not a thing in the world), that renormalizes (puts in the world) a thing

    I think I understand a thing about renormalization and pragmatics that only I understand

    the agent is unknown: it's like a system, but with quenched disorder: integrating this out 

        more generally: unreal objects are effective, arising from uncertainty

        scene graph lives in description of the agent as: input -> scene graph -> action, but no actual agent does this








## Returning to the debate

The difference between modern and classical AI has nothing to do with the presence or absence of probability in the theory, or the presence or absence of data. Rather, it is about how the distribution that describes an agent $p(I,O)$ is factored.

Classical AI and cognitive science makes strong claims about the factoring, often introducing intermediate variables whose values are data types from computer science, like trees or graphs, hence the term *symbolic AI*

Modern AI, reminiscent of behaviorism, makes much weaker claims. View ChatGPT as a. learned version of a distribution $p(I,O)$. ChatGPT's version of $p(I,O)$ clearly resembles a person's $p(I,O)$ in ways which are hard to dismiss (though the extent to which it "really" understands beyond superficial structure is a topic of continual debate).

But there is *no* kind of factorization assumption in the model. Or rather, there are intermediate latent variables in the system's architecture, but they don't correspond to anything obviously interpretable, like syntactic structure, or a 1st order logic's representation of world knowledge.

Is this a bad thing? A good thing? That rather depends on whether you believe those latent variables are part of the true structure of the world. If yes, then something like ChatGPT can only perform well to the extent that it approximates them.

On the other hand, if you are sceptical about the nature of these latent variables, then their absence in neural AI systems might seem rather like a feature. Of course, being sceptical about things like syntactic structure or sentential meaning is a hard route to go down (see the above examples) and you need to explain why these things *appear* to be present in cognition.







Weaker claims should be preferred over stronger ones in the absence of evidence. So what does the evidence for the stronger claims of classical AI and cognitive science look like?

The first class of arguments are what I would call *appeals to poverty of stimulus*.

They go like this: if there were no conditional independencies, the distribution $p(I,O)$ would be unlearnable or, as in the case of neural nets, would require orders of magnitude more data to learn than a human does.  (In Chomsky's words: "By the age of four or five (normal) children have an almost limitless capacity to understand and produce sentences which they have never heard before.")



<!-- Here, the response a Quine or a Skinner might make is this:
humans are exposed to an enormous non-stop multimodal stream of data, and what's more, they have the inductive biases of millions of years of evolution. If you think of the training cost of, say GPT3, as playing catch up with evolution, then the comparison to human learning is much less clear cut. -->



The other set of arguments are what you could call *appeals to "duh!"*. They go like this: people can identify grammatical structure, visual structure (objects in a scene), and many other symbolic objects that appear in cognition. When someone tells me that my keys are in the kitchen, and I go to the kitchen, it would be bizarre to understand that behavior in terms of the acoustic signal I receive and the motor movements I make. It just seems obvious that these things are *there* and need to be worked into AI systems.

While there are ways to respond to both these criticisms, it is futile, of course, to try to give a final word on which side is right.


## jaynes

Jaynes' vision is for Bayesian probability to serve as a foundation for the sciences, a point which he argues its originators like Laplace and Bernoulli well understood. In cosmology and astrophysics, Bayesian inference does indeed play a key role. Here, the scientist's uncertainty might be on the location $\theta$ of a planet, and the data $D$ is collected by telescopes. The description of the uncertainty is then 

$p(\theta | D) \propto p(D | \theta) p(\theta)$ (underlined with posterior, likelihood, prior)

Typically, you compute this "posterior probability" $p(\theta| D)$ using some approximate method, a procedure often called "performing inference".

Given the obvious scientific applications of reasoning rationally under incomplete information -- as Jaynes argues, that situation describes all of science -- it is interesting that one of the main legacies of Jaynes' statistical work is in the study of cognition. Here the goal is to understand how humans (and other animals) process "data" from their senses, transform it into information about the world, and how they take actions. Or more succinctly: how intelligence works.

















## The mind as software

the age of computation 
    concretized this intuition by taking it literally, and trying to describe (and implement) the mind as an actual program. In this vision, the rules of grammar of human languages are exactly like the rules of programming language syntax, the meanings of sentences are exactly the same as the meanings of mathematical propositions or programs, planning is a search algorithm, memory is a database, and so on.

    The intricacy of these small analogies, building into a larger bridge give a sense that computation was the right tool for describing cognition in the same way that, for example, calculus is the right tool to describe motion, or that linear algebra is the right tool to describe the quantum world. 

If these "symbolic" intuitions seem less ubiquitous in the deep learning era, it's worth bearing in mind the field of interpretability research, which tries to extract from 

    interpretability research reveals a diehard intuition that underneath 
        is a symbolic
            struggling to get out.

Modularly breaking hard problems into smaller ones is a standard theme of computer science, and via the central analogy
     the claim is that it is key to how the mind does its thing.
