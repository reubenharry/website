---
title: "The Mind Projection Fallacy"
slug: "mind-projection"
date: 2026-09-28T12:00:00-04:00
draft: true
description: "The mind projection fallacy"
series: "The Concept of Mind"
seriesOrder: "2"
---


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


# The Mind Projection Fallacy

Althought primarily a physicist, whose advisor was Oppenheimer, Edwin Jaynes' legacy is in large part as a Bayesian statistician. His posthumously published tome "Probability Theory: The Logic of Science" does what it says on the tin and presents a vision for how probability theory is the right tool for handling the incomplete information that science inevitably involves.

The book is partly didactic, partly a manifesto, and partly a history of why Jaynes' way of using probability, broadly "Bayesianism" fell out of favor in physics. The answer to the last part is that a different philosophy of statistics, frequentism, was adopted in biology and elsewhere, and became dominant in the 20th century.

*The Logic of Science* is peppered with scathing but entertaining tirades against frequentism, and its mathematically brilliant but apparently unpleasant hero, Ronald Fisher. The meat of these critiques are examples of where the frequentist method fails or is simply not applicable, in contrast to the Bayesian approach, which Jaynes vigorously argues is correct by construction.

But the real issue is conceptual. In Bayesianism, distributions are a way to describe a scientist's belief about the state of the world. This is a belief, not a certainty, because a scientist practically never has complete information. By contrast, in frequentism, distributions describe frequencies of events in the world.

For Jaynes, conceiving of probabilities are things in the world is the result of the "mind projection fallacy". A good example is a stochastic process, like Brownian motion, which describes, among other things, the movement of a particle in a fluid. As shown in the figure, the particle's trajectory jitters apparently randomly. But this randomness, in the "Jaynesian" picture, is not a property of the world. Rather, the real particle moves, if erratically, totally deterministically. The stochasticity is the scientist's incomplete knowledge, since they cannot measure the positions of all the atoms which are bumping into the particle and causing it to jitter. 

<!-- Similarly, when you describe a process as stochastic, like the Brownian motion of a particle in a fluid, there is no stochasticity in the world, but rather an effective description of the unknown collisions of atoms with the particle. If you knew the positions and velocities of all the atoms in the fluid, the stochasticity would disappear. -->

In the same way, to say that it is equally probable that a coin lands heads or tails is a statement both about the coin and also your knowledge; you really mean that the sorts of information you have to hand, like watching the toss, have no influence on your belief about the outcome. In viewing randomness as a property of the coin, not the person modeling the coin, you have "projected" a property of your mind into the world.

    The mind projection fallacy is responsible for the frequentist world view, is Jaynes' point, since it results in probabilities having to be viewed as things in the world. To make this make sense, you have to interpret them as frequencies, so that a statement about the probability of a coin landing heads really is a statement about the physical world. His thesis is that this leads to hopeless contradiction and murky ill-motivated methods. This in contrast to the lucid clarity and simplicity of Bayesian probability, Jaynes happily reports, in a verdict that has aged pretty well, all things considered.

# Jaynes and bayesian view of the mind

    One important feature of this pipeline in the context of cognition, which was understood by Edwin Jaynes (on which more later) is that it is necessarily probabilistic. Sensory data is incomplete and to work out what is going on in the world, the mind needs to perform *inference*. 
Something that was evident to Jaynes was that his conception of probability theory as a logic for dealing with incomplete information was a natural description of what an agent does in the world. A person, being such an agent, receives a constant stream of sights, sounds and other sensations, and integrates them into a belief about the outside world.

This kind of Bayesian view of the mind has since developed into a subfield of cognitive science. An example is vision, where the challenge is to describe how a person takes the electrical signals coming from their eyes and constructs a belief about what things are in the world, where, moving in what directions, with what mass, and so on.

A good example is the Bayesian approach to vision (and the AI problem of interpreting an image) discussed above. Here, the mind is the Bayesian agent, and the data is the signal from the retina (or perhaps the pixels of an image).
The unknown $\theta$ consists of the objects in the world (see figure TODO).

Diagram

In this case, the idea is that the agent does vision by inverse graphics: they have a notion of how a particular configuration of objects in the world would be rendered into an array of pixels (or how it would cause light to land on the retina), and they invert this to obtain a distribution over objects.  Attempts have been made to do this, where $\theta$ is a *scene graph*, consisting of objects, their properties, and their relationships to each other (figure TODO).

Agents receive data over time, and also time actions interleaved with receiving data, so the setting 
Bayesian RL. Diagramatically:

agent world loop

Diagramatically, the kind of picture 


    later:
But cognition is especially interesting because it involves Bayesian statistics in a second way: the mapping itself, from sensory data to actions, seems like it could be naturally described by thinking of the mind as a "scientist", going from data (coming from the senses) to a belief about the world, and then from that belief to actions. 


## What is the world made of?

> "The world...
> is made of land, sky, bushes, sparrows, 
> ships, waves, rivers, cities,  
> large and small, fairs, radishes,  
> all kinds of hammers, paper, saws,  
> streets, rooms" - thus he continued counting      

> and counting - "valleys, plains mountains,  
>hills" - and while the doctor and nurse  
> were bent over him in the hospital  
>still his lips were moving  
>and counting -- "cauldrons, spoons, books,  
>drawers, jars" -- and the last words  
>which he uttered were: "thumbtacks, buttons"

or more fundamentally, fields.

On the other hand, this is not the external world in the sense that people usually mean. That world contains 
    ...

manifest image



I imagine that most people have the following view of how we perceive the world:

We look
the light and sound are produced by contact with the objects out there in the world, 

In other words, the external world is a partial observation of the manifest image, which we then reconstruct.

But have we committed the mind projection fallacy here? The concern is that the manifest image, along with
 might be better thought of as a description of an agent's belief, rather than a description of the external world itself.

Hofstadter isomorphism quote

In that case, a better description of the agent would 
    Their belief is then over the physical state of the world.

The relationship of the manifest image to the scientific image is a philosophical question, but delightfully, AI operationalizes it: in order to have a sense of what is inside the "black box" of a neural network, you need to specify what is in the world.

    This distinction is useful, because the root of the difficulty in symbolic AI and interpretability is in the relationship between the manifest and scientific image. 
        really an old problem, basically Plato
            From a scientific perspective, what is so exciting about AI is that it forces the question. What I mean is that "What is a chair?" sounds like the kind of insufferably academic philosophical quandry that 
                until you realize that either explicitly or implicitly, an AI agent must know the answer in order to function. Chairs, but also wars, birthdays, sadness, gender, pastrami sandwiches, corporations, high noon and geese. 
            
            if you can say with clarity 


This problem is really hard. When interpretability research is applied to problems with a precise specification, one can find the algorithm that it must be doing. 
    For instance, a series of 
    nice papers study how neural nets learn to solve modular arithmetic problems, and find an answer that bears the natural structure of the problem (irreducible representations)

The tricky thing about cognition is actually understanding what the structure is in the world that is being represented by the system. 

destination: the key question everything about interpretability hinges on is: what is the right way to think about the manifest image?

# Locality

Our standard intuition about the manifest image follows the "Mario" picture of the world.

![Mario](images/mario.png)

In this platforming game, the state of the world can be described by an array of pixels,
    this is the scientific image of the world

But, in the world of Mario, a cactus is 

it exists because in the code that defines the state of the world, 
    and it has the "cactus" tag.

To say that the cactus is green is to say that the cactus has the "green" tag.

introduce json 

In Mario, the properties of objects are local, in the sense that 

but by construction, there is a lot of structure behind that. The 

I would say that most people have an intuition about properties in the real world that mirrors Mario.
    Properties are registered 

    A person is alive because



or:
In the world of Mario, the redness of a brick or the movability of a 
    are properties of the world. That is, given the complete state of the world, these things can be extracted.

Or:
    given complete information about the world, is there a algorithm that 
        a local algorithm in fact

Of course, knowing the properties requires inference, but











# or babyai



This assumption that the scene graph is a description of the unknown state of the world is where the mind projection fallacy is lurking. 

To get a sense of this, it's useful to consider the world depicted here (and coded up here[todo: link]). This is a toy example used for RL research. By design, the world consists of a scene graph: objects with properties like color, relationships (this key opens that door), walls, rules about how you can move (not through walls), and so on. So we can say with confidence that if your goal is to answer questions or take actions, then the optimal approach is to infer the state of the world, and then take actions based on that. Any other approach, like learning a function 
    will at best reduce to the above, and at worst be wrong.

As discussed, the real world, like babyAI, has an analogous notion of a scene graph (objects have properties like position, size, orientation, color, texture, weight, and so on, and relations to other objects like above, below, inside, etc). But is this really a description of the state of the world, or an effective, perhaps conventional, description of an agent's model of the world?
    what's the alternative?

    effectiveness with variational inference: i.e. we do approximate inference with a factorized model, or we do exact inference but our model has factorization




jaynes' insight about use of probability theory for model of a thinking system

the nicest version of symbolic AI

input and output

two levels of modeling

this has spawned a subfield of Bayesian cognitive science

what is the world made of?

back to the mind projection error




This inference consists of the mind's model of the world, as construed by the scientist, combined with a procedure for actually performing the inference, like sampling or optimization.

Diagramatically, the scientist's model looks like:


where the relationship between data and belief is described by an inner (nested) model which itself looks like:

data  --- inference(world - data) --- belief over world 

The full nested model:

full mermaid: sensory data -| data - world |--> belief over world - actions: the model (joint distribution of latent and data)

mind projection is a kind of modeling error concerning the world







##

the manifest image is not a description of the world, but of an agent's belief about the world.


A respect for the pernicious slipperiness of the mind projection fallacy is not something the field of Bayesian cognitive science has inherited from Jaynes. 
<!-- This becomes increasingly apparent when push comes to shove, and the details of the approach need to be worked out.  -->


### next: locality

objects are there, color is in the object, phoneme is in the sound, beauty is in a face



### 

the mind projection fallacy is really tied to intuition that physical objects are just blobs of matter, and therefore manifestly real.

But are they part of the generative process?

Locality: 


confusion:
    many possible good models? what's a model? a distribution over data? what does it mean to be the state of the world?
        what really is a latent state? is locality the issue. or no?


In this picture, the scene graph is the latent variable; that is, it is the unknown state of the world, which the agent has a belief about.


What has been assumed in this set up is that the scene graph really is a description of the world. To get a sense of what this means, 

The generative process that generates the images is, broadly speaking, *local* in the sense of physics. For instance, the RGB value of the pixels contained in the key are red because of a property of the latent object at that location. Not everything is local in the model, but the 
    assumption is that locality lets you infer the state of the world 

    The latent description has a notion of position, and the pixel space description has a notion of position, and these two roughly align. The redness of the key gives rise to red pixels

    The significance of this property is that it allows the agent to infer the state of a part of the world from data about that part of the world. 

    When everything is
        you would need to know about everything everywhere (at the time) in order to know about anything anywhere at any time. 

  the fact that the pixels in the 
    are red depends on a property of the object at that location.

If you want to model an agent that observes images like the one shown here and takes actions in this world, then indeed, the Bayesian approach is to attempt to *infer* the scene graph from the image. In this artificial world, there is no question about the generative model that produces the data; that is, there is no question that the positions and properties of the objects are the latent state of the world.

The status of things in the real world is another question. The color red, for example, seems like a property of an object, but the perceptual quality of redness is in truth very complex. It is obviously correlated with material properties, but depends on 
    texture, 
    But worse still

    In other words, redness is not a local property of the object. In fact, objecthood itself might not be local. 
        ship of theseus

    locality: address...



The manifestation of the mind projection fallacy here is the idea that the scene graph is not a description of the world at all, but rather a description of the agent's inference about the world. If this is the case, it makes no sense to try to infer the "true" scene graph, any more than it would to infer the "true" distribution describing the position of a particle.

Initially, this perspective seems counterintuitive: looking around, objects like a birch tree, the blue sky, the door of your apartment all clearly appear to be there, in front of you, in the world. The idea is that the whole thing you are used to thinking of as the outside world is not that at all

A conclusion you might draw from this is that the "real" world is grey and drab, bereft of color and other properties. But, on this viewpoint, this is the fallacy again -- greyness and drabness are properties exactly like redness; they live in the agent's mind just as much as redness does.

<!-- aren't in the world any more then redness is. -->


what ai would look like if this were true: deep learning, connectionism








a british postbox is red, a 
you might think that redness is a property of an object, but 
    if you try to pin down the physical 
    that corresponds to perceptual redness[Of course, if you define redness by wavelength of light, then 
    ; the issue is that this doesn't correspond in a simple way to what we perceive as red.]

water drops: are they one object or many? Is a tree an object? Does that include the roots?

if a matter of getting details right, then these questions would be just pedantry. But the concern is that objects aren't really in the world, they are in the mind. Or in the scientist's image of the mind.

This much is clear, but the distinction between what is in the world and what is in the mind is subtle. 


 that this is the most fundamental example of mind projection there is: the whole visual scene, complete with objects, is in the mind. The world is just atoms moving around.


## False dichotomies 

https://twitter.com/Canada/status/1751261285163958759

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































## Conditional independence

From the scientist's perspective, the corollary is that their model of the mind has a *conditional independence* property: the input and output of the mind are assumed to be independent given the belief about the world. For example, if you are trying to predict the respond of a frog to the sound of a fly, the claim here is that the acoustic details of the signal like its spectrum only influence the reaction insofar as they influence the frog's belief about the whereabouts of the fly.

The hope is that this conditional independence property simplifies the problem, because you can express the joint distribution p(o,a) in terms of p(o, b) and p(b, a).








# The mind projection fallacy in cognitive science

The Mario picture of the world.

    there are physical objects
    there are properties which are not visible but exist, like Mario's velocity, how high he can jump, etc.

    The symbolic perspective is that the real world is just a more complicated version of Mario. Certainly it's easy to see why someone would believe this.










# mind projection cogsci

diagram one:

wrong:
(observation) -- |boundary| -- (scene graph) -|boundary| -- (action)


right:

(world) -- |boundary| -- (reconstructed observation) -- (scene graph) -|boundary| -- (action)
    | ---------------------------------------------------------- |



IDEA: we marginalize out uncertainty over the agent (from outside observer perspective) and this renormalizes the agent's belief about the world by accident