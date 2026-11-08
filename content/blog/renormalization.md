---
title: "Renormalization and language change"
slug: "renormalization-and-language-change"
date: 2026-10-14T17:00:00-04:00
draft: true
---

Renormalization is the same of a quite simple technique for studying how physicals change as you integrate out degrees of freedom. As is typical with this kind of thing, the applications which motivated renormalization to be understand are truly complicated and subtle, as are the calculations that are involved.

But the idea itself is easy to explain. Consider a Markov Random Field on a 1D lattice like this:

```

```

A configuration of the system is a point in $\{-1, 1\}^N$, where $N$ is the number of sites in the lattice. We place a prior over configurations by the [Boltzmann distribution](todo):

$$
p(x) \propto \exp\left(-\beta E(x)\right)
$$

where $\beta$ is a control parameter and $E(x)$ is the energy, defined as:

$$
E(x) = -\sum_{\langle i, j \rangle} x_i x_j
$$

Here, the sum is over all pairs of adjacent sites in the lattice. So states in which adjacent sites have the same value have higher probability.

Now suppose we marginalize out every other site in the lattice, as in:

todo: diagram

or mathematically: $p_e(x_{even}) = \sum_{x_{i,odd}} p(x)$

The key observation is that we can write this new distribution as $p_e(x_{even}) = \exp\left(-\beta E_e(x_{even})\right)$ in terms of a new energy function $E_e(x_{even})$:

$$
E_e(x_{even}) = -\sum_{\langle i, j \rangle} x_{even,i} x_{even,j}
TODO FIX
$$

Renormalization then studies, in a continuous setting, how the energy function changes and flows towards fixed points, and analyzes the properties of the fixed points in the standard way (linearization, eigenvalues). The spectacular thing, which is not the present focus, is that you can derive an enormous amount of rich physics by thinking in this way.

The relevant point here, however, is that we have two ways of viewing the distribution

either the belief of an agent with $E$ on the state space $X$, 
    or the belief of an agent with $E_e$ on the state space $X_{even}$.

as the distribution arises from $E$ with odd sites integrated out, or as the distribution arising directly on the even sites from $E_e$.


Now for language. The way linguists often think about semantics, or the information in natural language, is by analogy to mathematical logic. 

Start with a set of words $U$
and a set of states $W$. 

Then, rather analogous to the energy function, we have a function $S: U \times W \to \{0,1\}$ which tells you which words can be said truthfully of which states.

So we have a prior over pairs of words and states, given by:

$$
p(u, w) \propto \exp\left(-S(u, w)\right)
$$
TODO: off by a log

What happens in language is that other processes reweight this distribution. For instance, 
    scalar implicature

By a process which is described here, we get a new distribution

Now there a semantics which
namely: 

$$
S(u,w) = todo
$$

So there are two ways of viewing the belief of an agent:
    either 
