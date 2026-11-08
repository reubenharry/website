---
title: "The Problem"
slug: "the-problem"
date: 2026-09-21T17:00:00-04:00
draft: true
description: "The problem with interpretability research"
series: "The Problem with Interpretability"
seriesOrder: "5"
---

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
