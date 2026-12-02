---
title: "Learning Physics"
slug: "learning-physics"
date: 2026-10-11T21:05:00-04:00
draft: true
---

the joy of learning physics is of the blind men and elephant variety. That is, 
    piecing together 
    from different perspectives. This experience was ubiquitous in learning. Mean field theory, for example, is motivated
        self consistent. But it is also simply an instance of variational inference with a product family of distributions. Marrying these perspectives takes careful thought.
        For a grander
            mass in condensed matter often means the spectral gap of
        In classical physics, it means the metric
        Understanding quantum field theory (I don't) requires understanding how these are the same thing

don't explain the subject in the order it was discovered: e.g. quantum mechanics. or: derivation with a clever trick. tricks are useless, because they cannot be replicated.

differential forms for heat and work
mean field in the physics language vs variational inference
    difficult not because,
        but because the explanations lacking the conceptual clarity that good engineering practice would have 
    A concrete example is mean field theory, which is quite an important concept in condensed matter physics. The way this is typically taught is, as the name suggests, to imagine a mean field, by
    This is a disaster. First, the whole thing is unmotivated. Second, it is hard to map out: is this a very specific trick? What is the domain of applicability? Finally, and most importantly, it totally obscures the general technique, which has nothing to do with physics.
    A good explanation would present mean field theory as variational inference with a Gaussian prior (link: todo). 
    Not only does
        this avoid duplicating explanations - you can now just look up 
            but it separates the mathematical idea from the physics. Moreover, it makes generalizations obvious: you could choose a different prior, for instance. 

I mean the author of the average textbook. this physicist is an effective object, if you will.
	Physicists don't value compositionality. A good programmer sees the value in reducing a problem into a solved one, and then invoking standard tools (libraries, naming conventions) to solve it. 
	The presentation of the renormalization group, a notoriously subtle topic, is a good example. The idea of RG is to construct an operation that moves your through the space of distributions on your field theory
	calculus: parametrization of the distribution
	reduces to a problem of non-linear dynamical systems.
	The ontological problem: physicists never just say what objects are

I spent a lot of time in the last 5 years learning applied maths and physics. You can see here the sort of thing I learned:

While there a lots of specific reasons I did this, the overarching one is that they are beautiful subjects and I found it exciting and compelling to grapple with them.


My wife has this theory about Italians, which is that they have used up all their aesthetic taste 
    on clothes and food and cars, and have none left
        which is why they play Wonderwall at high volume for all occasions

I have a similar theory about physicists. Their sense of elegance and beauty is well developed, but so totally used up on 
    manifolds, and 
        that they have nothing left for teaching or programming. The think of programs as sequences of instructions
            This is weird, because lambda calculus and functional programming share the aesthetic values
                Physicsts would love this stuff - they just aren't exposed to it.

Then there are the learning materials - textbooks and notes and lectures.
These subjects are also hard, in the sense that there is a long climb before you get a good view. As such, finding ways to learn that reduce the friction is hugely rewarded; struggling 
    but learning smoothly is hugely rewarding.

I didn't really have people to teach me, so the quality of my learning was dictated by the textbooks and notes I chose to use.

This is all to say that I started to get quite opinionated about what good learning materials look like for applied mathematics and physics.



I say physics in particular because pure mathematics doesn't suffer from the maddening issues that 

The best way to frame the problems, and the solutions is by analogy with software development. Actually I think this is more than an analogy; the principles of writing good code are a special case of the principles of writing good learning materials in general. The only difference is that software engineers are acutely aware that writing readable, rewriting, abstract, modular, concise and elegant code is both hard and worthwhile. Judging by my experience with physicists and their books, they seem to think that good teaching is easy and pointless.

I'm obviously gearing up for a rant here, so I'll preface it by saying that I'm speaking generally. There are many instances of physicists and physics textbooks that are outstanding. It's more a gripe about the culture of the field. While on the topic of caveats, I'll also note that AI plays some role in changing my opinions on what good materials look like, but not *that* 
    Essentially, it means that I don't care if you write confusingly ambiguous sentences anymore. I still care if the large scale structure of the presentation is coherent. Similar remarks apply to programming.

The problems:


Modularity: the hardness of physics phenomena typically comes from the intersection of several ideas, each non-trivial, which are entangled in a beautiful way. Statistical mechanics, for instance, takes the idea of an entropic belief distribution and applies it to the phase space of a physical system. Once you understand each piece of the puzzle, the combination is straightforward, but often didactic materials don't tease them out. In fact, the opposite: physicsts like to show off by 

Programming, or at least the kind of programming that no physicist has ever been exposed to, values compositionality. That is, a 
    in such a way that each
        putting them together requires nothing more than the individual parts and a totally regular means of composition. Doing this well is an art.

This point about modularity has several corollaries, which I'll make via the analogy with software. First, imports. If you are a good programmer, you know when to write something yourself, and when to outsource it to a library that does it better than you could. By contrast, quantum textbooks invariably include a poorly thought out, muddled explanation of lienar algebra and Fourier transforms. You learn what a tensor is in
    but you aren't told what it really is (a universal multilinear map). The idea is that you are smart enough to grok this intuitively after years of work

This material is totally independent of physics, but a student would never know. And worse, 
    replicated poorly, again and again. Shankar's Quantum Mechanics at least separates out the maths into a preface chapter, but 

This is crazy. I don't need to hear a physicist's terrible, and probably wrong, explanation of eigenvalues, couched in a physical language. I specifically only want 
    physical descriptions of things that are specific to physics.

Worse still are implicit imports. Often when I find a paragraph
    I realize that what has happened is that there is some piece of knowledge that the author has internalized, and which they have assumed of the reader.
        Better to make the dependencies explicit. This way I can start anywhere, and work out what I'm missing.
       
Software is also hierarchical. You don't write everything in a single file of thousands of lines. You break it up into modules. Doing so requires you to think about what depends on what, often making sacrifices and compromises in the service of a 

By contrast, physicsts textbooks read linearly. 

Collaboration: software is written by teams. Not only does this enforce 
    readable code, but it gets more done. 

    It isn't possible for a single author to write an adequate textbook any more than a person could write a (real) programming language. It's just too much work for a lifetime. If you believe you can, then your standards of what an acceptable textbook is are too low.
    Moreover, it should be a living changing document; apart from typos, it's hard to get a design right the first time, so you need to be able to iterate.

Types: 
    what is a field
    If they had written "a map from R^n to R^m$ where the domain denotes space and the range some other space, that would have done the job. 


Here are the only physics textbooks I liked:

Shankar's

Simons and Altland CHECK todo

These embody basically none of the above principles, but are at least written by dedicated authors.

The physics textbook I hate the most is Griffiths's Introduction to Quantum Mechanics.

This commits every possible sin. First, you could read the whole thing and do all the problems, and still have no idea what the basic rules of quantum mechanics are. You'd probably think it was about solving PDEs. 

It is the same philosophy of education that 
    memorize paragraphs of Latin

    Instead, you should think that solving PDEs arises as an instance of quantum mechanics in a particular infinite dimensional setting.
    It explains maths, but not well
I hate it.


I think that teaching, programming and physics all 