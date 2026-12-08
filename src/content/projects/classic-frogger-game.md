---
title: "Classic Frogger Game"
date: 2021-06-07
summary: "Refactored a legacy Java Frogger game into MVC, then added ten levels, lives, a timer, sound and a high-score menu."
cover: "/images/projects/classic-frogger-game/froggermenu-2.png"
stack: ["Java", "Gradle", "MVC"]
origin: "https://umritsneha.wordpress.com/2021/06/07/classic-frogger-game/"
icon: "🐸"
---

<div class="gallery">
<img src="/images/projects/classic-frogger-game/froggermenu-2.png" alt="Frogger main menu" loading="lazy" decoding="async" width="748" height="998" />
<img src="/images/projects/classic-frogger-game/helpsubscene-1.png" alt="Frogger help screen" loading="lazy" decoding="async" width="748" height="1001" />
<img src="/images/projects/classic-frogger-game/scoresubscene-1.png" alt="Frogger high scores screen" loading="lazy" decoding="async" width="750" height="1003" />
</div>

## Overview

This coursework focused on maintaining an already existing software, which is, the Classic Frogger Game. This included refactoring as well as extensions to the available codes. The non-refactored codes that were provided can be found [here](https://github.com/hirish99/Frogger-Arcade-Game).

## Major Refactoring Activities

Firstly a Model View Controller Pattern was used to arrange the classes. The model handles data and represents the game objects. It further allows us to update the controller of the data changes. The controller is used to control the data flow into model object and update the view whenever the data changes. The view is responsible for rendering the data received from the model.

Moreover, considerable changes were made to different classes to support the idea of single responsibility. Meaningful Javadocs were also added and the files were organized into packages. Large classes were broken done to improve encapsulation.

## Major Extensions

<div class="gallery">
<img src="/images/projects/classic-frogger-game/level1-1.png" alt="Frogger level 1" loading="lazy" decoding="async" width="750" height="1005" />
<img src="/images/projects/classic-frogger-game/level5.png" alt="Frogger level 5" loading="lazy" decoding="async" width="748" height="1003" />
<img src="/images/projects/classic-frogger-game/level10.png" alt="Frogger level 10" loading="lazy" decoding="async" width="752" height="998" />
</div>

A total of ten distinct levels of increasing difficulty was added into the game. Different game components were also added which included game lives and a timer. Furthermore, sound snippets were added based on the actions of the player. Other elements were added such a an insect that would allow the player to gain bonus points and also snakes and crocodiles that could take the player lives when stepped upon. Last but not least, a menu screen was added that allowed the user to obtain more information on the five best scores.

## Reflections

Throughout the implementation of this project, I was able to gain several skills. These included code maintenance and using GitHub to load updated versions of codes. I also learnt how to implement build files using Gradle and Gradle Wrapper.

Please find more about the source codes from my [GitHub](https://github.com/SnehaUmrit/COMP2042_CW_hcysu1) account!
