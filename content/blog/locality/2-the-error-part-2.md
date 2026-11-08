---
title: "The Mind Projection Fallacy"
slug: "mind-projection"
date: 2026-09-28T12:00:00-04:00
draft: true
description: "The mind projection fallacy"
series: "The Problem with Interpretability"
seriesOrder: "2"
---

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

# The Mind Projection Fallacy

Althought primarily a physicist, whose advisor was Oppenheimer, Edwin Jaynes' legacy is in large part as a Bayesian statistician. His tome "Probability Theory: The Logic of Science", posthumously published, does what it says on the tin and presents a vision for how probability theory is the right tool for handling the incomplete information that science inevitably involves.

The book is partly didactic, partly a manifesto, and partly a history of why Jaynes' way of using probability, broadly "Bayesianism" fell out of favor in physics. The answer to the last part is that a different philosophy of statistics, frequentism, was adopted in biology and elsewhere, and became dominant in the 20th century.

*The Logic of Science* is peppered with scathing but entertaining tirades against frequentism, and its mathematically brilliant but apparently unpleasant hero, Ronald Fisher. The meat of these critiques are examples of where the frequentist method fails or is simply not applicable, in contrast to the Bayesian approach, which Jaynes vigorously argues is correct by construction.

The real issue, however, is a conceptual one. In Bayesianism, distributions are a way to describe a scientist's belief about the state of the world. This is a belief, not a certainty, because a scientist practically never has complete information. By contrast, in frequentism, distributions describe frequencies of events in the world.

For Jaynes, conceiving of probabilities are things in the world is the result of the "mind projection fallacy". A good example is a stochastic process, like Brownian motion, which describes, among other things, the movement of a particle in a fluid. As shown in the figure, the particle's trajectory jitters apparently randomly. But this randomness, in the "Jaynesian" picture, is not a property of the world. Rather, the real particle moves, if erratically, totally deterministically. The stochasticity is the scientist's incomplete knowledge, since they cannot measure the positions of all the atoms which are bumping into the particle and causing it to jitter. 

<!-- Similarly, when you describe a process as stochastic, like the Brownian motion of a particle in a fluid, there is no stochasticity in the world, but rather an effective description of the unknown collisions of atoms with the particle. If you knew the positions and velocities of all the atoms in the fluid, the stochasticity would disappear. -->

In the same way, to say that it is equally probable that a coin lands heads or tails is a statement both about the coin and also your knowledge; you really mean that the sorts of information you have to hand, like watching the toss, have no influence on your belief about the outcome. In viewing randomness as a property of the coin, not the person modeling the coin, you have "projected" a property of your mind into the world. 

The mind projection fallacy is a [category error](). Much as the average taxpayer is not a specific person, a stochastic process is not a special kind of process. In the spirit of Ryle's hunch that our thinking about cognition is mired in a category error, the goal here is to explore how the mind projection fallacy crops up in thinking about cognition.


<!-- Mind projection is an example of Ryle's category error -->

<!-- The world doesn't call to a random number generator when you flip a coin. -->

<!-- The mind projection fallacy is responsible for the frequentist world view, is Jaynes' point, since it results in probabilities having to be viewed as things in the world. To make this make sense, you have to interpret them as frequencies, so that a statement about the probability of a coin landing heads really is a statement about the physical world. His thesis is that this leads to hopeless contradiction and murky ill-motivated methods. This in contrast to the lucid clarity and simplicity of Bayesian probability, Jaynes happily reports, in a verdict that has aged pretty well, all things considered. -->

# The manifest image
    At a first impression, the AI landscape half a century after The Concept of Mind has given Ryle the final say. Instead of dividing a hard problem into many easier subparts,  a system like a large language model is one impenetrable monolith which ingests text as input and divulges it as output. Nor can you reach into the machine and find the software, in the sense of a database of facts about the world, rules of grammar for English, or instructions on how to be politely deferential to users.

    These rapid developments have not left scientists in the state of zen calm that Ryle might have hoped. The true believers in symbolic AI were never going to get on-board with a project entirely anathema to their principles, but what is more surprising are the views of the people actually working on LLMs.  A standard introductory waltz, repeated in hundreds of papers and talks begins by observing the truth universally acknowledged that modern AI is a black box, the inner workings of which remain opaque.

    Interpretability is the name typically given to the project of opening the black box. The implication, presumably, is that if we prised the box open, we would see a system of logical rules and mechanisms. Rules like “if you see a sentence ending with ‘?’, it is a question”. Or, if you see a striped black and white horse, it’s a zebra. Symbolic AI is dead, but its convictions about the software of the mind live on in this pursuit of interpretability.

    A detailed, and impressive example of this kind of work can be found here: https://already-clean.goodfire.com/.

It isn't a surprise that neural nets are so vexing to so many people, and inspire so many attempts at interpretation. The whole approach, tracing back to connectionism and behaviorism, eschews the abstractions that populate our intuitive description of the mind. 

In a physical sense, the world might be made of atoms or fields, and people are physical objects in the world, and the input and output are physical signals (photons on the retina, vibrations in the inner ear, electrical impulses to muscles). But this is not the world in which humans operate. When I look for my keys, it seems obvious that an adequate description of what I am doing must involve a description of the world consisting of physical objects (not least the keys themselves), events (I took a taxi yesterday - could I have left them there?), and other agents (Did my wife take them? Would she do that?).

All sorts of other abstractions inhabit the world, like the plot of Harry Potter, the history of Poland, and the meaning of 
    saudaje

Philosopher Wilfrid Sellars coins the term "manifest image" to describe this view of the world, by contrast to the "scientific image" - that is, bare physical description. Going forward I'll adopt those terms[^1]. 

At the root of any attempt to understand the mind, or to understand a neural net, is the question of how the manifest image and scientific image relate. 

The challenge, in making the Bayesian approach to cognition (or any symbolic approach) precise is to understand how the manifest image relates to the scientific image.

[^1]: I am mindful that terms like these have baggage, and I don't claim to be using them how they are used in the philosophy literature.

To see what I mean by this, it is instructive to consider the example of playing a computer game, a setting where we can be precise about the manifest and scientific image. Below is a screenshot from Neverwinter Nights, which I liked playing as a kid.

![Neverwinter Nights](images/neverwinter-nights.png)

My input is the pixels on the screen, and my output is the key presses I make. The state of the world in the game looks something like this: 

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

Obviously this is a bit impressionistic. What is important is that a state like this does exist, by construction: the program that simulates the game world is defined in terms of such a description.

This "JSON" description of the world, the analogue of the manifest image, is also the fundamental description of the world. That is, it is also the scientific image.
    In Mario, the relationship between the manifest image and the scientific image is simple: they are the same. That is, the complete description of the state of the world is the manifest image.
        can change the color or position by changing the JSON object

As such, if you are trying to define an agent that plays the game as well as possible, it is unavoidable that they must infer this state from the pixels, and reason in terms of it. To put it another way, any description of a successful player factorizes into a function which obtains a belief about the state from the pixels, and a second function which uses that belief about the state to take actions.


## The RPG World View

Historically speaking, the research program of symbolic AI has taken the view that the manifest image works much the same as this computer game, if more complex. So, when I walk around Washington Square Park, and see 

![Washington Square Park](images/washington-square-park.png)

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

import bayesian below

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