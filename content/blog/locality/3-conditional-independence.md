---
title: "Conditional Independence"   
slug: "conditional-independence"
date: 2026-10-12T17:00:00-04:00
draft: true
description: "Conditional Independence"
series: "The Problem with Interpretability"
seriesOrder: "3"
---

topics:
- cond indep for language
- cond indep for symbols generally 
- cond indep for marr levels: skimming off
- cond indep follows from reality of the objects in world, but converse not true
- end to end backoff

gta version of the model:
data - part of world - property
net - mind - (data<->property)

retinal signal - pixels - game state

formal notion of essential property:
given an observation O, there's a thing O' that generated it and the property is a deterministic function of O'
e.g. you get an image, but there's a scene graph that generated it, and the color of the sofa is a deterministic function of the scene graph

the rg preservation of conditional independence idea

RG and mind projection is encapsulated in the example of brownian motion: exists by integrating out degree of freedom, act as if is description of reality

intewgrating out the isomorphism

 is lightning an object

platonic hypothesis





locality: word to word factorizsation for translation
mind projection, rg: we do something


  ah: imagine for long texts, we have: text - content - text: but for short subtexts, no such locality. we try to find closest local theory: renormalization in an interesting setting. yes! the setting of x - a - x, rather than x - a
translation and locality:
    in fact there is no spec. translation works by inferring effect and context: so these get marginalized out, yielding effective theory? ooh, good thinking
        from sentence, we infer acoustic signal and context etc (stuff in world), and are trying to write effective theory of these amrginalized out:
            we want the theory to look local, so to factor according to variable like syntax

ok so the hierarchical var theta is key: to the scientist, there isn't a conditional independence, but to the agent being modeled, there is. so the goal is to find the conditional independence that best describes the agent.
    - what is in the mind:
    - the model's model of a person's mind

hierachical var over the data cond indep
holism and open systems
where mech interp fits in 

effective theories and the pos/mom statistic

predicting decisions: what is a decision

thoughts:
    do: the cond indep is a property of the scientist's belief, or the scientist's belief about the agent's belief...
        consider the bird case, in which neural data and behavioral data are separate things
        idea: from human behavioral data, we're trying to back out what is the task. ok so different data:
            a video. but also: how a person captions a video. and we try to back out the structure
    do end to end (options are symbolic ai, or interp, given structure) after data structure
    then after net structure, do: question is what structure is in the data


the interesting circularity: behavior defined abstractly

or:

With the goal in mind of developing a modern account of the category error that Ryle inputes to symbolic AI, it's time to add some detail to the probabilistic view of cognition. 

# Structure? What structure?

alterman quote here

The motivation for interpretability research revolves around the intuition that the data has structure, so that a neural net trained on it must be learning that structure, or features of it. Since the goal of these essays is to present a rethinking of this worldview, it is useful to first make it precise. Bayesian statistics, and in particular theconcepts of latent variables and conditional independence, provide a natural language for doing this.

What is conditional independence? Briefly, if you have variables $a \in A$ and $b \in B$, then there is a space $\mathcal{P}_{A,B}$ of distributions (or rather densities) $p(a,b)$ over the joint space $A \times B$. But given a third variable $c \in C$, there is a subset of these which can be written in the factorized form $p(a,b) = p(a,c)p(c,b)$. These distributions describe a situation where the corresponding random variables $\mathcal{A}$ and $\mathcal{B}$ are conditionally independent given $\mathcal{C}$. Graphically:

[^3]: It's worth noting that classical cognitive science did not typically use probability theory as a tool, so when I say that probability theory describes many researchers' intuitions, I am aware that this may not be how they would put it. Without being too polemical, my sense is that the aversion to probability in symbolic approaches to AI was at heart a sociological issue rather than a technical one; researchers were trained in tools from logic and computer science, and didn't really understand probability theory beyond as a way to tack real numbers onto propositions.

```mermaid
graph LR
    A((A)) --- C((C)) --- B((B))
```

This denotes any distribution of the form $p(a,b) = p(a,c)p(c,b)$. The diagram is meant to visually suggest that information flows along the lines, but can be blocked by the intermediate variable. That is, if the value of C is known, then we might write:

```mermaid
graph LR
    A((A)) --- C((C)) --- B((B))
    style C fill:#444,color:#fff
```

to indicate that information can no longer flow from A to B (the shaded node is the conditioned variable). Note that how much of a restriction this is on $p(a,b)$ depends on what space $C$ is. If $C$ is the Cartesian product $A \times B$, then conditional independence is a vacuous claim, but if it is small, then conditional independence is quite restrictive.
 
  could do videos from GTA instead
A concrete example: suppose I have a dataset of videos of objects being dropped. The point at which they hit the ground is not shown, but I want to predict the time at which this takes place. Intuitively, the way to do this is to first ascertain the position and momentum of the object in phase space, and then use this to predict the landing time. Accordingly:

```mermaid
graph LR
    V((Video)) --- P((Position / Momentum)) --- T((Landing Time))
```

and: can be read backwards: if you wanted to make a video...

The point is that if you are trying to predict the landing time from a video, the information in the video is relevant only insofar as it tells you about the position of the ball in phase space. Other information in the video, like the presence of a kettle in the background, might tell you about the scale, which helps you determine the position and momentum, but is otherwise irrelevant.

and: no randomness in the world
So to say that the data has structure is to say that some latent variable in the world which was involved in the process of generating the video - in this case the position and momentum of the object - and that the landing time is conditionally independent of the video given this latent variable.

<!-- Also note that the conditional independence is not a statement about the data so much as a statement about the space of possible beliefs you might have about the data. That is, the possible beliefs about the relationship between a video and the landing time, i.e. a distribution p(video, landing time) can be expressed in a factored form p(video, phase space)p(phase space, landing time). -->


Note that the third variable here, which is the output we care about (i.e. the thing we want to get from the data) is key to statements about structure. It is true that one can say that regardless of the task at hand, there is structure in a video, in the sense that there is a generative process that produced it, which could be inferred. But this generative process is essentially everything that ever happened up until the video was captured; typically when we talk about structure, we implicitly have a task in mind that dictates what is and isn't relevant.

To give an example from cognitive science illustrating the role of conditional independence, consider a recording of English speech, which we want to translate into French. Standard linguistic claims about structure in this data, like phonological structure, amount to the following picture:

```mermaid
graph LR
    A((Acoustic Signal in English)) --- P((Phonology)) --- T((Acoustic Signal in French))
```

The assertion of the above diagram is that the complexity of the spectrogram in the acoustic signal can be abstracted into some simpler variable, which is then all that is needed for a further task. That is, given that our goal is to produce a translation, information in the input acoustic signal only matters insofar as it tells you about the phonological structure of the English sentence. For reference, the phonological structure of the English sentence "To think is to forget a difference" would be something like[^2]

```
/tu θɪŋk ɪz tu fɚˈɡɛt ə ˈdɪfɹəns/
```

[^2]: This motto comes from Borges' story Funes the Memorious, about a man who remembers everything, and cannot abstract - a prescient warning about overfitting. 


<!-- To talk about the phonological structure of the English sentence is to say that there is a variable that makes the input and output, conditionally, independent. That is, given that the translator is trying to determine what French sentence to produce as a translation, the acoustic signal only matters insofar as it tells you about the phonological structure of the English sentence. -->

Linguistic identifies a series of such intermediate variables. Very roughly, some of these are:

```mermaid
graph LR
    A((Acoustic Signal)) --- P((Phonology)) --- M((Morphology)) --- S((Syntax)) --- Sem((Semantics)) --- O((Output))
```

To give an intuition about how to interpret this, consider the well-known observation that words' meanings are independent from how they sound. If you didn't know the word "cot", and had to guess what it meant, the fact that it sounds similar to "cat" doesn't help you. Now, a pedant would object instantly and note that often sound *does* influence meaning; for example, if you had to guess the meaning of "walking", its phonological similarity to "walk" does help you.
This doesn't seem to be in the spirit of the observation, but how to make this formal? The answer is in the above diagram: Semantics and Phonology are *conditionally* independent, given morphology. The morphology of "walking" looks something like:

```
phonology:   /ˈwɔkɪŋ/
morphology:     WALK + -ing
                  |       |
               root    gerund
```


So information about sound does tell you about meaning, but only insofar as it tells you about the morphology of the word, e.g. its tense, number, etc.

# The implication of data structure

If the data in question does indeed have this structure, then successful attempts to perform the task in question necessarily must respect it. For instance, if you are trying to predict the landing time from a video, you cannot do better than first working out, up to your uncertainty, the position and momentum of the ball in phase space, and then using that information to predict the landing time. 

This conclusion is the basis for the program of symbolic AI. For instance, given the apparent linguistic structure in an acoustic signal, it seemed obvious at the time that a system to translate or otherwise manipulate language should be divided into a system to map from acoustic signal to phonology, another from phonology to morphology, then syntax, and so on.



# Interpretability and conditional independence

This second conclusion is the basis for a large body of interpretability research, which can be thought of as inferring the algorithm from either the parameters of the neural net, or a dataset of pairs of inputs and the network's outputs.

The way to think about this is to imagine that the neural net is "generated" by a latent algorithm, and that by inferring this algorithm, we can make generalizable predictions. Moreover, our uncertainty about the algorithm is constrained by an assumption of conditional independence that directly mirrors the structure of the data. That is, there is a large space of possible algorithms, but all of them first infer a belief about the position and momentum of the ball and then use that to predict the landing time:


```mermaid
graph LR
    W((Neural net parameters)) --- A((Structured Algorithm)) --- B((Behavior))
```

The promise of this picture is that given we are concerned with predicting behavior, such as the ability to determine landing time from a video, we only need the neural net parameters insofar as they inform us about the algorithm. More simply: we can distill "software" from the neural net's "hardware"; in the spirit of Marr's 3 levels of description.

Although it is slightly involved, it is illuminating to discuss the situation more precisely. The core idea is that there is a *nested inference*. On the outer level, we - the scientist - are performing a regression, to determine the function that relates inputs and outputs (such as videos and landing times) from a dataset of pairs of inputs and outputs of a trained neural net. Concretely, given $q(v,t | \theta)$, and observations of pairs $(v,t)$, we want a posterior $q(\theta | v,t)$, which parametrizes a system mapping from videos to landing times.

But the function $q(v,t | \theta)$ is *itself* specified as a statistical program , that infers a posterior over the object's position using some inference algorithm (to be inferred by the scientist), and then uses this to predict the landing time (using some other algorithm).  So we, the scientist, are doing an inference about the inference of the (idealized) agent that describes the network.

```{=html}
<div style="font-family: system-ui, sans-serif; font-size: 0.9rem; line-height: 1.3; margin: 1.5em 0;">
  <div style="display: flex; align-items: stretch; justify-content: center; gap: 0.75rem;">
    <div style="align-self: center; padding: 0.6em 1em; border-radius: 999px; background: #444; color: #fff; font-weight: 600;">Video</div>
    <div style="align-self: center; color: #888;">→</div>
    <div style="flex: 1; max-width: 22rem; border: 1.5px solid #333; border-radius: 6px; padding: 0.6em 0.75em;">
      <div style="text-align: center; font-weight: 600; margin-bottom: 0.5em;">Agent parameterized by θ</div>
      <div style="display: flex; gap: 0.5rem; align-items: stretch;">
        <div style="flex: 1; border: 1px solid #999; border-radius: 4px; padding: 0.4em;">
          <div style="text-align: center; font-size: 0.8em; color: #555; margin-bottom: 0.35em;">Inference</div>
          <div style="display: flex; flex-direction: column; align-items: center; gap: 0.15em; font-size: 0.85em;">
            <span>Video</span>
            <span style="color: #888;">|</span>
            <span>Phase Space</span>
            <span style="color: #888;">|</span>
            <span>Landing Time</span>
          </div>
        </div>
        <div style="align-self: center; writing-mode: vertical-rl; transform: rotate(180deg); font-size: 0.75em; color: #555;">Belief about Object</div>
        <div style="flex: 0.7; border: 1px solid #999; border-radius: 4px; padding: 0.4em; display: flex; flex-direction: column; justify-content: center; align-items: center;">
          <div style="font-size: 0.8em; color: #555; margin-bottom: 0.35em;">Prediction</div>
          <div style="border: 1px dashed #666; border-radius: 4px; padding: 0.35em 0.6em;">Policy</div>
        </div>
      </div>
    </div>
    <div style="align-self: center; color: #888;">→</div>
    <div style="align-self: center; padding: 0.6em 1em; border-radius: 999px; background: #444; color: #fff; font-weight: 600;">Landing Time</div>
  </div>
  <div style="margin-top: 0.75rem; display: flex; flex-direction: column; align-items: center; gap: 0.25rem;">
    <div style="color: #888; font-size: 0.8em;">⋮ observes (v, t)</div>
    <div style="border: 1.5px solid #333; border-radius: 6px; padding: 0.5em 1em; text-align: center;">
      <div style="font-weight: 600; margin-bottom: 0.2em;">Scientist</div>
      <div style="font-size: 0.9em;">infer q(θ | v, t)</div>
    </div>
    <div style="color: #888; font-size: 0.8em;">⋮ θ</div>
  </div>
</div>
```


<!-- That is to say that the algorithm is characterized by being the thing which is sufficient to predict the network's behavior in the task we care about. Thus, any information in the parameters of the net are only useful for predicting behavior to the extent that they inform us about the algorithm. Note the resemblance to Marr's 3 levels of description. -->
,

<!-- For instance, in the case of the videos of falling objects, suppose we have trained a neural net to predict the landing time. It has generalized well, and works beyond the training set. We have access to the parameters. We also have a fairly precise specification of the task, in that for any video, we know what the landing time is. -->
<!-- well...any video? -->

<!-- Our goal, vis a vis interpretability, is to infer the middle variable, namely the algorithm implicit in the network. Further, we know that whatever this algorithm is, it consists of some procedure to obtain a belief about the position and momentum of the ball from the video, and a procedure to take this belief and predict the landing time. -->


            We also know, therefore, that the neural net's behavior must factorize as a map from a video to
                GOOD: what about the question: where in a specific nn, given input, is the position and momentum of the ball?
                    interesting: non locality of this: claim is only that there's an algorithm we can map to. further assumption of locality
            note: there's a latent task, and there's the observed one, which is humans doing a thing (humans, not net!)
                although it is hard to specify
                    we imagine that there is a function that maps a video to a landing time (as accurately as possible given the incomplete information in the video)

            What we are interested in is making general statements about the neural net's future behavior. Can it be tricked? How fully does it generalize?

            Network Weights /  performance data - Algorithm (Inference over (Video - Belief about Phase Space - Landing Time)) - Task

            This is a statement about a reasonable belief about (stochastic) functions which perform the task: there is a conditional independ


            Suppose we have trained a neural net to perform the task of predicting the landing time from these videos. Let's say it works and generalizes to new videos from new angles, and so on. Because we know that the data has structure, if the neural net is taking advantage of this structure, it must be 



## What is the world made of?

The above describes a Bayesian perspective on the way we typically think about structure in data and in a neural net. It should be clear from this description that the structure of the latter very much depends on what we believe is the structure of the former.

for instance, the world in a human sense consists of 
    whereas the generative process as we understand it in a technical sense is the content of physics. This would seem like an abtruse problem for philosophers, if not for the fact that it is operationalized by AI: if you can't specify what structure is in the data, you cannot specify what it means to make an interpretable system.

 Suppose, for example, we want to do interpretability for an NN trained to caption images, one of the striking qualitative successes of 2010s deep learning. The task of captioning an image appears to involve the structure of an image in an obvious way: to produce an accurate caption, like the one below, we need to first extract from the pixel array some description of the objects that appear, their properties and their relationships. Something like:

![A cat sitting on a chair](./cat.png)

```json
{
  "relation": "sit-on",
  "subject": "cat",
  "object": "chair"
}
```

Thus, the conditional independence is:

```mermaid
graph LR
    I((Image)) --- S((Scene Graph)) --- C((Caption))
```

<!-- Applying this worldview to reality 
puts it in contact with a series of difficulties, which might seem like pedantry at first, but point to conceptual issues. -->

Our goal is to characterize the behavior of the algorithm, for example to have some confidence that it provides accurate captions. But unlike performing addition, specifying what it means to provide accurate captions is not clear. We might believe that there is such an abstract specification of the task, but we don't have it to hand. That is, we cannot write down a function that takes a pair of an image and a caption and says whether the caption is accurate. Or rather, we only can in terms of the intermediate structure we are positing, such as a scene graph and a grammar of English. In terms of those variables, we could write a semantics such that captions which are not true are invalid. 

But it is rather hard to find an intermediate variable like the scene graph which actually induces conditional independence. Certainly image captioners that actually work don't naturally factorize in this way; they just go end to end, so that the intermediate variables are at best layers of a neural net which do not admit a canonical interpretation as a scene graph. 

so the question: when we talk about events, causes, 
    objects, properties, relationships, etc, what are we actually talking about?


how to approach issue of locality?
    idea: reverse: scene graph in the image. certainly this seems intuitive: when we...
## The category error

If you look around the world, the visual scenes you see clearly appear to consist of objects, with properties, and relationships between them. Similarly, speech clearly consists of words and sentences, with meanings. There is, intuitively, some locality here: the scene graph is a function of a particular piece of visual data, and the meaning is a function of the sentence.

On detailed consideration, these intuitions often prove misleading. For example, color seems like an obviously local property of an object, but the more you study it, the more it becomes clear how subtle, and non-local, it is (todo: link). The same could be said not only for the meaning of a sentence, but even its phonology; while there are correlates of a sound in a spectrogram of speech, these are neither necessary nor sufficient for determining the phonetics.
    As a result, symbolic approaches to speech recognition proved much harder than expected; or more bluntly, they still don't work.

The idea of this series of articles is that forensically investigating the origin of these intuitions of local structure, rather than trying to formalize that structure, is the best route to understanding what is going on with deep learning.















## Conditional independence and the mind

or:
When people invoke the concept of the mind, by contrast to the biological brain, they have in mind an abstraction that lets you describe intelligence in terms that are removed from the details of the neurons in the brain. 

In more precise terms, the claim is that the biological brain and its behavior are conditionally independent given a level of description called the mind. That is, understanding the biological details of what neurons are doing informs you about how a person behaves only insofar as it informs you about the mind.

Brain - Mind - Behavior

These beliefs about conditional independence lead to particular ways of doing science and engineering, when it comes to cognition. For instance, a large swathe of cognitive science (and historically, AI) takes the existence of a mind, in the above sense of a software description, as a given, and tries to infer what it looks like from data. 
    The existence of such a level of description, and one which resembles software in a computer, is the premise on which symbolic AI and cognitive science were founded. Thus, researchers who knew nothing about neuroscience felt that they could build useful models of intelligence by characterizing the mind.


the mind, as envisioned here, is a very complicated variable: it is itself a dynamical system which takes in sensory data and produces actions.
    (I suppose this is Marr's functional)
    At this point, assumptions about conditional independence are again fundamental to symbolic AI. 
As a concrete example, suppose that we are trying to understand what an Anglo-French translator does, which in a literal sense is to take acoustic signals corresponding to English sentences and produce acoustic signals corresponding to French sentences.
<!-- Moreover, the mind itself, viewed as a joint distribution over inputs and outputs (respectively, sensory data and actions) appears to exhibit conditional independencies.  -->


## Systematicity, or generalization

ok: makes invalid hypotheses unrepresentable

physics example: predicting a particle

best to use computer game example

The reason that conditional independence seems so obvious 
    is that it explains the apparently systematic

For example, 

What conditional independence gives you is systematicity.

# End To End

These efforts to build neural parsers did not take off, because as it turned out, it worked better to build a neural net that mapped directly from English sequences of words to French sequences of words.

In image captioning, the ornate systems to map a pixel array to a scene graph, and then to a caption were similarly replaced with a single neural net that mapped directly from the pixel array to the caption.

This kind of "end to end" approach, not taking advantage of the apparent conditional independencies to factorize the problem, is typical of deep learning and explains the resistance it met in communities where this structure was taken for granted.

that the correct solution factorizes according to the intermediate variable
so if the neural net doesn't factorize in this way, then one of two things is true:

*Either*, the network will not work in a more general setting, beyond the data it is trained on, *or*, it has secretly learned the structure that it ought to have.

Scepticism about neural nets in the 2010s tended to focus on the first of these two possibilities, and as such, constantly predicted that deep learning was about to hit a wall, and that symbolic methods would have to come to the rescue.

As this stance became increasingly untenable, opinion has shifted to the second, so that a huge amount of research is going into finding the structure, i.e. the intermediate variables, that the network has secretly learned.

The argument of this series is that the assumption of conditional independence is false, so that neither of these conclusions is correct. For instance, syntactic structure, while certainly something you can define, does not make the input and output of translation conditionally independent, nor are the input and output of image captioning conditionally independent given a scene graph. 

As a consequence, the fact that neural networks for translation or image captioning do not factorize into parts which extract syntactic structure or scene graphs is not a shortcoming, but exactly what you would expect.

why does it seem
and what it this structure really? we can reliably extract it


important: what you get from the variable is systematicity

For instance, a language processing system that doesn't first obtain the syntactic structure 

general critique like "doesn't really understand", meant: lacks the structure that it ought to have

dichot: *either*, the models were not going to work generally
    or, they had secretly learned the structure that they ought to have

<!-- Moreover, this description itself is assumed to factorize according to variables like phonology.  -->
So, early attempts to build translation systems assumed that the natural approach was to separately build a system that extracted phonological form from an acoustic signal, syntax from the phonological form, and meaning from the syntax.

Similar ideas apply to other areas of cognition, like vision. 
IMPORT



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

```mermaid
flowchart LR
  File["input: \"9 + 3\""] --> Parse[Parse]
  Parse --> Tree["syntax tree"]
  Tree --> Eval[Evaluate]
  Eval --> Num["12"]
  Num --> Prime["isPrime?"]
  Prime --> Out["output: False"]
```

First, the program needs to parse the string into a tree of symbols:

```
    9
   +  3
```

Then it evaluates it, to get a number: 12. At this point, it has gleaned the abstract object, a number, and can do the meat of the work, which is to check if it is prime.

The idea of symbolic AI is to treat a person's brain as hardware running programs not unlike the calculator above. The input, instead of a file, is a stream of sensory data. The output is motor movements. For instance, suppose we want to understand what happens when a person is asked a question like "Is it sunny outside?" and answers "Yes". First, the brain needs to parse the question into a grammatical representation; this requires several stages, that turn the acoustic signal into a series of abstract phonemes, then words, and then arrive at a grammatical structure for the sentence.

```
              S
           /  |  \
         Aux  NP  AdjP
          |   |    / \
         Is  it Adj  PP
               |    / \
            sunny  P   NP
                   |    |
               outside  ∅
```

This is then evaluated, to return a property that can be checked (the weather outside). At this point, the mind has a semantic representation of the question, and can consult its knowledge about the world. This is gathered from other sensory data (looking outside), following a similar pipeline of parsing and evaluation. Putting these together, an answer is obtained:

```mermaid
flowchart LR
  Acoustics[Acoustic signal] --> Parse[Parse]
  Parse --> Syntax[Syntax tree]
  Syntax --> Eval[Evaluate]
  Eval --> Prop[Property: weather outside?]
  Vision[Visual signal] --> Scene[Scene / world state]
  Scene --> Prop
  Prop --> Answer[Answer: Yes]
```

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

