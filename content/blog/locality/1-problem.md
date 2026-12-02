---
title: "The Problem"
slug: "the-problem"
date: 2026-09-21T17:00:00-04:00
draft: true
description: "The problem of intelligence"
series: "The Problem of Intelligence"
seriesOrder: "1"
---


> "The world...\
> is made of land, sky, bushes, sparrows,\
> ships, waves, rivers, cities,\
> large and small, fairs, radishes,\
> all kinds of hammers, paper, saws,\
> streets, rooms" - thus he continued counting\
> and counting - "valleys, plains mountains,\
>hills" - and while the doctor and nurse\
> were bent over him in the hospital\
>still his lips were moving\
>and counting -- "cauldrons, spoons, books,\
>drawers, jars" -- and the last words\
>which he uttered were: "thumbtacks, buttons"
- Natan Alterman


What problem is AI trying to solve? Particularly before the 2010s, the answer was made clear by the sharp distinction between data processing tasks that were simple and those that were unsurmountable, as nicely summed up by this XKCD comic:

[]https://xkcd.com/1425/

If you worked in AI before the success of deep learning, you had a keen sense of this distinction. Counting the black pixels: easy. Counting the birds: hard. Determining the pitches of an acoustic signal, determining the identity of the speaker: hard.

The unifying quality of the hard tasks is that they involve concepts of the world in which humans operate. In a physical sense, the world might be made of atoms or fields, and people are physical objects in the world, and the input and output are physical signals (photons on the retina, vibrations in the inner ear, electrical impulses to muscles), but the world in a human sense consists of objects (as in the above quote), more abstract entities like events, concepts like 

    But this is not the world in which humans operate. When I look for my keys, it seems obvious that an adequate description of what I am doing must involve a description of the world consisting of physical objects (not least the keys themselves), events (I took a taxi yesterday - could I have left them there?), and other agents (Did my wife take them? Would she do that?).

Philosopher Wilfrid Sellars coins the term "manifest image" to describe this human world, by contrast to the "scientific image" - that is, bare physical description. Going forward I'll use the shorter terms "high level" description and "low level" description.

The quest to understand (and engineer) intelligence operationalizes a question which historically has been purely for philosophers, namely: what is the relationship between the high level and low level descriptions of the world?

The answer to this question determines how you approach cognitive science and AI. The mainstream opinion in the second half of the 20th century was that the relationship was hierarchical: one could chunk the low level description into increasingly abstract features. The most classic examples of this are language (acoustic signal goes to phonemes, then words, then syntax, then semantics and then information) and vision (retinal signals go to edges, then shapes, then objects, then scenes and then information). Overall, the point is that the high level is a function, perhaps a complex one, of the low level.
    
Accordingly, systems which need to operate in terms of the high level - and the premise is that this is what intelligent systems do - should climb theis ladder of abstraction, processing data into increasingly abstract features. Fuel was thrown on the fire of this project by the irresistible analogy to computer science, where just such a relationship between low and high level descriptions is present in software (e.g. the description of an operating system in terms of simpler and simpler components). 

This perspective on intelligence, and the research program which carries it out, is what I would refer to as "symbolic AI". Although, for sociological reasons that are not relevant here, probability theory was not in the toolkit of symbolic AI researchers for a long time, I would say that the modern version of symbolic AI is to view the high level as a latent variable, the low level as observed data, and an intelligent system as a Bayesian agent which infers the former from the latter, then manipulates it.


This view of the relationship between low and high level descriptions may or may not be true in the real world - that is the topic of these essays - but is true by construction in video games, which provide a useful reference point for thinking about intelligence. 

[] gta

If you play Grand Theft Auto, the low level description is how the array of pixels on the screen changes over time, as a function of your inputs. But the latent description contains objects, events and agents. Smoothing over the details, the world state in GTA might look something like:


```json
{
    "objects": [
        {
            "type": "table",
            "color": "brown"
            "position": [10, 10]
        },
    "goblin": {
        "position": [8, 11],
        "type": "agent",
        "velocity": [0, 0],
        "health": 100,
        "inventory": ["mushroom", "star"],
        "power": "small",
        "jump": true,
        "facing": "right",
    },
    "player": {
        "position": [10, 11],
        "type": "agent",
        "velocity": [0, 0],
        "health": 100,
        "inventory": ["mushroom", "star"],
        "skills": ["sword", "shield"],
        "level": ...
    ...
    }
    ]
    "events": [
        {
            "type": "goblin_attack",
            "target": "player",
            "damage": 10,
        }
    ]

}
```

<!-- Obviously this is a bit impressionistic. What is important is that a state like this does exist, by construction: the program that simulates the game world is defined in terms of such a description.

This "JSON" description of the world, the analogue of the manifest image, is also the fundamental description of the world. That is, it is also the scientific image.
    In Mario, the relationship between the manifest image and the scientific image is simple: they are the same. That is, the complete description of the state of the world is the manifest image.
        can change the color or position by changing the JSON object -->

Insofar as an agent is able to play GTA successfully, they must extract this latent structure from the pixels, and use it to take actions.

<!-- As such, if you are trying to define an agent that plays the game as well as possible, it is unavoidable that they must infer this state from the pixels, and reason in terms of it. To put it another way, any description of a successful player factorizes into a function which obtains a belief about the state from the pixels, and a second function which uses that belief about the state to take actions. -->

## The GTA World View

Broadly speaking, symbolic AI takes the view that the real world has a structure of this kind
    When someone is looking for their keys, they are reasoning in terms of objects (the keys, the car that might contain them), agents (your friend who might have taken them), events (you took a taxi yesterday - could you have left them there?)

Historically speaking, the research program of symbolic AI has taken the view that the manifest image works much the same as this computer game, if more complex. So, when I walk around Washington Square Park, and see 

## Interpretability

Symbolic AI is not a live field - it didn't work and connectionism (deep learning) did - but its perspective still survives, implicit in interpretability research.

What made people pay attention to deep learning in the 2010s was in large part the qualitative success at tackling the hard tasks, requiring the high level structure of the world. Image captioning, which started to work quite well in this decade sums up both the visual and linguistic abilities: a deep learning system was able, fairly reliably, to take an image and describe 

[]

import: options

Perhaps the most striking feature of deep learning is that it cut against the grain of the symbolic AI intuition. Considering captioning, it seems obvious that the task factors into two parts: extraction of information from the image using knowledge of vision, and production of a caption using knowledge of language. But the deep learning approach does not produce the intermediate variable, a description of the image in the abstract, in any representation that aligns with 
    JSON 


    For instance, even after the advent of well performing neural nets, it was felt that to translate, one should first train a neural net to parse, and then another to translate, and so on. These could all be jointly trained, but nevertheless would route through intermediate variables like syntax, by construction. 

    Instead, it turned out, both here and in countless other situations, that it was better to go direct: take English words in, spit French words out. 

If you belief in symbolic AI, you have to draw one of two opposing conclusions. One is that neural nets don't generalize, and indeed this was the main thread of criticism of deep learning in the 2010s. The alternative is that the neural net has in fact learned the structure that it ought to have, in the sense that latent in the neural net is an algorithm that does exhibit this conditional independence, at least approximately.

Both of these veins of thinking were ubiquitous in reactions to the emergence of deep learning, but as it has become most robust and better at generalizing, the 
    of symbolic thinking has shifted to the second. Under the banner of interpretability, a vast amount of work is going into opening the black box of a neural net and seeing what is inside.

What does it look like to question the assumptions of symbolic AI, and what is the consequence for interpretability research? This is the topic of the following chapters of this series, starting with Ryle and his intuition about a [big mistake of a special kind]().


<!-- ![Washington Square Park](images/washington-square-park.png)

the underlying state of the world is described by a "JSON" object like:

```json
{
    "objects": [
        {
            "type": "fountain",
            "color": "white"
            "height": {10, "units": cm}
        },
        {
            "type": "tree",
            "color": "green"
            "height": {10, units: cm}
            "position": [10, 10]
        },
    "events": [
        {
            "type": "jazz music",
            "position": [10, 10],
            "velocity": [0, 1],
            "cause":...
        }
    ]
    ]
    ...
}
```

Perception, from this perspective, is the act of extracting something like this information from raw sensory data.

More recent incarnations of this vision

import bayesian below -->



















message: a good explanation is a prediction, and this in general can't be done unless the network is compressible.





What is interpretability research actually trying to achieve? What is an explanation of a neural net?

to reveal the algorithm implicit in 

What these algorithm is depends on the task, of course. When a neural net is tasked with solving a problem with a known specification, like adding numbers, or winning at chess, it is natural (and I think correct) to believe that the solution that a neural net arrives at must implicitly contain the structure needed to
    For example, work on [how neural nets learn modular arithmetic]() shows not only that this algorithm can be found, but that it does so in a way that involves the abstractions native to that domain (irreducible representations, and so on).

When it comes to intelligence more broadly, the task is less clear, but broadly speaking, one might say that it is to predict the future. To this end, an agent must extract a belief about the state of the world from its multi-modal sensory inputs, and reason and take actions based on that inferred belief. One can make this precise with Bayesian RL agents, and indeed, this is a research program in cognitive science.

Crucially, the nature of what the agent is doing depends on what you think the world is like. Suppose you have the Mario view of the world, where 

Then the agent must be extracting
    This is the perspective of symbolic AI

But if the manifest image is not the world, then this is not what is happening.

For example, if phlogiston
    is part of the world, then an agent that
    But if it isn't, then an agent needs to do no such thing.

The point here is that everything in AI comes down to the relationship between the manifest image and the scientific image.









From the perspective of symbolic AI, neural nets were met with a predictable scepticism, because they contravened all the principles of software engineering that

a view that they didn't *really* work

As time has progressed, the obvious success of deep learning has meant that this view is untenable. The natural bastion, for people who 
    is that a neural net is just a very obfuscated symbolic AI program, and a complex scientific investigation can unwrap that 

On this view, the benefit of deep learning is that it is just a clever way of learning the right symbolic AI program.

Whether this is true or not depends on whether you believe that the problem at hand has symbolic structure which ought to be represented in order to do the job well.
