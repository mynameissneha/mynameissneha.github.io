---
title: "Software Engineering Group Project"
date: 2021-06-07
summary: "I led a team building an Android app that plays sound in sync across nearby phones over Bluetooth Low Energy and NTP. We won Best Demo Team."
cover: "/images/projects/software-engineering-group-project/screenshot-2022-08-11-103232.png"
stack: ["Android", "Java", "Bluetooth LE", "NTP"]
origin: "https://umritsneha.wordpress.com/2021/06/07/software-engineering-group-project/"
icon: "📱"
---

**Project Title: Ad-Network For Collaboration Among Mobile Devices**

> Awarded Best Demo Team for meritorious project.

## Overview

Amongst the multiple fast paced technological changes happening throughout the years, Bluetooth Low Energy (BLE) has emerged as a state-of-the-art feature especially when it comes to short-range communication. The BLE technology has been defined as a promising solution in this project due to its universality and availability. The aim of this group project is to build an Android Application that will allow nearby smartphones to connect using Bluetooth Low Energy and perform an action in unison. The action included playing a sound snippet synchronously.

<div class="gallery">
<img src="/images/projects/software-engineering-group-project/screenshot-2022-08-11-103232.png" alt="Screenshot of the Android app" loading="lazy" decoding="async" width="1024" height="572" />
<img src="/images/projects/software-engineering-group-project/screenshot-2022-08-11-103257.png" alt="Screenshot of the Android app" loading="lazy" decoding="async" width="1024" height="574" />
</div>

## Project Timeline

<figure>
<img src="/images/projects/software-engineering-group-project/sprinttimeline.png" alt="Project sprint timeline" loading="lazy" decoding="async" width="1024" height="403" />
</figure>

## My Primary Role

As the team leader, I was able to gain several skills throughout the implementation of this project. Since project management can prove to be a troublesome task when it comes to developing larger a software, we decided to adopt an Agile development method, more precisely, the Scrum Methodology. Thus, the project was divided into four major sprints each of which started with a sprint planning meeting and ended with a retrospective meeting to discuss the outcomes of the sprints.

The workload was divided into three main components which included Bluetooth Low Energy, Sound Synchronization and Handling Audio Outputs and Design and Interface. This project began with an abundant amount of research regarding implementing Bluetooth Low Energy and the different synchronization methods. This was followed by devising a sound synchronization methodology that would allow us to play the snippet from different smartphones within a certain parameter to play the snippet in coordination.

<figure>
<img src="/images/projects/software-engineering-group-project/soundsyncmethod.jpg" alt="Sound synchronisation method diagram" loading="lazy" decoding="async" width="504" height="724" />
</figure>

## Major Challenge

One of the main challenges that was faced during the implementation of this project was building an accurate synchronization methodology, such that, we are able to avoid even the shortest latencies. In order to achieve a common notion of time amongst the different smartphones, we made use of the Network Time Protocol (NTP) which implements a hierarchical client-server model. Using the atomic time from a specific time server, we were able to compute an offset that was used for the synchronized playback.

<figure>
<img src="/images/projects/software-engineering-group-project/internet.png" alt="NTP client-server model diagram" loading="lazy" decoding="async" width="967" height="316" />
</figure>

## Final Product

By the end of our sprint timeline, our team was able to build the application as per the functional and non-functional requirements. We were also able to obtain and refine our knowledge on Java programming using Android Studio. We further learnt how to make efficient use of GitHub to share our works as well as Latex to write official reports.

## Team Credits

**Team Members:** Lee Hui Fang, Loh Qian Kai, How Khai Chuin, Keitaro Mirakel Wongso, Ong Kwang Xi

**Project Supervisor:** Dr. Radu Muschevici

Check our [GitHub](https://github.com/Group-10b-SE-GP/BlueKa) account to find more about the source code!
