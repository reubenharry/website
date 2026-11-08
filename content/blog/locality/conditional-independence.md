---
title: "Conditional Independence"   
slug: "conditional-independence"
date: 2026-10-12T17:00:00-04:00
draft: true
description: "Conditional Independence"
series: "The Problem with Interpretability"
seriesOrder: "4"
---

topics:
- cond indep for language
- cond indep for symbols generally 
- cond indep for marr levels: skimming off
- cond indep follows from reality of the objects in world, but converse not true
- end to end backoff

scepticism about structure in neural nets and brains. But what do people actually mean when they talk about structure?

or:
The key concept in precisely characterizing intuitions about structure in AI is *conditional independence*[^3]. Briefly, one says that two random variables $A$ and $B$ are conditionally independent given a third variable $C$ if the density $p(a,b)=\int p(a,c)p(c,b)dc$. Graphically:

a - c - b

[^3]: It's worth noting that classical cognitive science did not typically use probability theory as a tool, so when I say that probability theory describes many researchers' intuitions, I am aware that this may not be how they would put it. Without being too polemical, my sense is that the aversion to probability in symbolic approaches to AI was really a sociological issue; researchers were training in tools from logic and computer science, and didn't really understand probability theory beyond as a way to add real numbers to propositions.

example

    or: what people have in mind when they talk about a mind as distinct from the physical brain is a variable that makes neuroscience and behavior conditionally independent. That is...
    That is, understanding the biological details of what neurons are doing informs you about how a person behaves only insofar as it informs you about a more abstract layer of description, which you can call the mind.
        there is a layer of description which
The notion of an mind that is abstractable from the biological brain's hardware is grounded in conditional independence. Specifically, the claim is that the biological brain and its behavior are conditionally independent given a level of description called the mind. That is, understanding the biological details of what neurons are doing informs you about how a person behaves only insofar as it informs you about the mind.

Brain - Mind - Behavior

This plausible premise was an inspiration for much of the work on cognitive science and AI in the last 50 years, not least because it implies that one can build a mind on a different substrate to a biological brain

and, perhaps more inteerestingly, if it isn't, why does it appear
    This second question is the subject of what follows.

The idea that a person could be abstracted from the biological details of their brain and moved to 
    follows from the above

Moreover, the mind itself, viewed as a joint distribution over inputs and outputs (respectively, sensory data and actions) exhibits conditional independencies. As a concrete example, suppose that we are trying to understand what an Anglo-French translator does, which in a literal sense is to take acoustic signals corresponding to English sentences and produce acoustic signals corresponding to French sentences.

To talk about the phonological structure of the English sentence is to say that there is a variable that makes the input and output, conditionally, independent. That is, given that the translator is trying to determine what French sentence to produce as a translation, the acoustic signal only matters insofar as it tells you about the phonological structure of the English sentence.

Input Acoustic Signal - Phonological Structure - Output Acoustic Signal

There are of course further intervening variables. Impressionistically:

Input Acoustic Signal - Phonology - Syntax - Meaning - Syntax - Phonology - Output Acoustic Signal

Similar ideas apply to other areas of cognition, like vision. 
IMPORT

These beliefs about conditional independence lead to particular ways of doing science and engineering, when it comes to cognition. For instance, a large swathe of cognitive science (and historically, AI) takes the existence of a mind, in the above sense of a software description, as a given, and tries to infer what it looks like from data. 

Moreover, this description itself is assumed to factorize according to variables like phonology. So, early attempts to build translation systems assumed that the natural approach was to separately build a system that extracted phonological form from an acoustic signal, syntax from the phonological form, and meaning from the syntax.

From this perspective, it's easy to see why deep learning met with so much ideological opposition. 
    A neural net takes advantage of precisely none of the assumptions above. Consider neural machine translation, for example. 
    Not only does 
        not decompose into separate steps of extracting syntax or semantics
        but the distinction between the low level mechanism (a function parameterized by a high dimensional vector) and an algorithmic description is totally absent.

This ideological opposition to deep learning has not waned in the face of its outrageous success as much as you would think. Instead, 
    denials of the viability of neural nets have been replaced with attempts to augment them with additional structure (neurosymbolic approaches) or to show that such structure has already been learned and can be distilled. That latter of these projects is nowadays called interpretability.

but the approach we'll take is to instead show why these independencies *seem* to hold, even if they don't





[^1]: A dynamical variant of this statement is probably more appropriate, e.g. that the output is a causal signal function of the input. The general argument still applies.



Symbolic views of cognition and AI are not always framed in terms of probability, but nevertheless, the central intuition is almost always that an agent, understood as a distribution over 
    inputs and outputs, exhibits conditional independencies. 

A classic example is language. One could describe the human ability to translate from English to French as a joint distribution over English and French sentences. So for example

From the scientist's perspective, the corollary is that their model of the mind has a *conditional independence* property: the input and output of the mind are assumed to be independent given the belief about the world. For example, if you are trying to predict the response of a frog to the sound of a fly, the claim here is that the acoustic details of the signal like its spectrum only influence the reaction insofar as they influence the frog's belief about the whereabouts of the fly.

The hope is that this conditional independence property simplifies the problem, because you can express the joint distribution p(o,a) in terms of p(o, b) and p(b, a).



A ubiquitous intuition about the mind is that it is abstractable from the details of neural hardware, in much the same way that software can

or in Douglas Hofstadter's words: 

> to explain the high-level traffic of symbol activation in its own terms-to make a theory which does not talk about the low-level neural events. If this latter is possible-and it is a key assumption at the basis of all present research into Artificial Intelligence-then intelli- gence can be realized in other types of hardware than brains. Then intelli- gence will have been shown to be a property that can be " lifted" right out of the hardware in which it resides-or in other words, intelligence will be a software property.

This property of being able to lift out the mind from the brain is really a claim about conditional independence. That is, 
    there is some description we could call Mental Software, such that:

Mental Hardware - Mental Software - Behavior
 
In other words, if one wants to learn how a brain will behave, it is sufficent to learn the 





## Conditional Independence

INTERESTING: this below is a distributional claim, i/e. a claim about models, not about the world

Conditional independence formalizes some ubiquitous intuitions about systematicity. 

I once pointed out to my brother the standard observation that words' meanings are independent from their phonology. Knowing that a word, like "cat" sounds similar to "cot" doesn't tell you anything about the meanings being similar.

Being
    he pointed out an obvious source of counterexample: "walk" and "walking", for example, are clearly correlated.

I responded that I meant that sound and meaning are independent modulo this sort of thing, but what exactly did I mean?

The precise statement of what I meant is that that is a morphological description of a word's structure, under which "walking", for example, is made up of the word "walk" and the suffix "ing".

Then, 

phonology - morphology - semantics

So the phonology and the semantics are *conditionally independent* given the morphology. Indeed, this could be seen as the defining property of the morphology; if it didn't create this independence, we would probably want to redefine it.

sufficiency

vision and abstraction:

    The scene graph is sufficient, which is to say that once you have it, you have all the information you need 


## Conditional independence



