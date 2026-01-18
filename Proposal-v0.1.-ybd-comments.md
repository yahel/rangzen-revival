---
title: "Dissent-Networking - RANGZEN REVIVAL PROJECT"
subtitle: "Circumventing Internet Blackouts in Iran"
author: "Lead: Yahel Ben-David, Ph.D."
date: "January 18, 2026"
version: "0.1"
---

YBD: Let's make this a project of De Novo Group - include the basic details, 501(c)3 in California that is highly reputable with a track record and robust leadership.  Lower the weight on Yahell as an individual and focus on De Novo Group as an organization. 

# XX
## XX
### A Proposal to Revive and Deploy Critical Dissent Networking Technology

**January 18, 2026 | Version 0.1**  
**Lead: Yahel Ben-David, Ph.D.**

---

## EXECUTIVE SUMMARY

As Iran enters its second week of the most severe Internet blackout in its history—disconnecting 92 million residents during the largest uprising since the 1979 Islamic Revolution—the need for infrastructure-independent communication has never been more urgent. This proposal outlines the revival of **Rangzen / Murmur**, a groundbreaking anonymous micro-blogging system specifically designed for this scenario.

### The Groundbreaking Technology: Communication Without Infrastructure

**For most people, the idea of sending messages without internet, cellular data, or WiFi networks seems impossible.** We've been conditioned to believe that communication requires infrastructure—cell towers, fiber optic cables, satellites, or at minimum, a WiFi router. **Rangzen shatters this assumption entirely.**

**Imagine this:** You're at a protest in Tehran. The government has shut down the Internet, disabled cellular networks, and even blocked SMS. Yet you can still send a message that says *"Police blocking Azadi Square—alternate route via Valiasr Street"* and within minutes, that message reaches thousands of protesters across the city. **No cell towers. No internet. No infrastructure whatsoever.** Just the smartphones already in everyone's pockets.

**How is this possible?** Rangzen turns your phone into both a radio transmitter and a living piece of the network itself. Using the same Bluetooth technology that connects your wireless headphones and the same WiFi Direct that lets you share photos between phones, Rangzen creates what researchers call a **"Delay-Tolerant mesh Network"**—a decentralized web of devices that pass messages from person to person, like a high-tech version of passing notes in class, except it happens automatically, invisibly, and can reach thousands of people.

**Here's the jaw-dropping part:** When two Rangzen users walk past each other on the street—even complete strangers—their phones automatically detect each other, connect and exchange hundreds of messages. Your phone becomes a relay station. If you received a message about protest locations from someone downtown, and you walk to a different neighborhood, your phone automatically shares that message with everyone you pass. Those people's phones then share it with everyone *they* pass. 

YBD: Missing the example scenario of longer-delayed distribution, in which a person traveling on a bus from town to town is a carrier of messages between these two, otherwise partitioned, communities. 


This isn't theoretical. The original Rangzen research team at UC Berkeley (2015-2016) built a working prototype that ran on ordinary Android phones and validated the propagation mathematics through computer simulations using real mobility data from cities like San Francisco and Milan. The physics works. The cryptography is sound. The code ran successfully. What was missing was the political will and resources to deploy it—until now.
YBD: much of the imnplimentation work for the Murmur Android app, was funded by a US-State-deparment $2M grant to De Novo Group - in 201X? 

### Three Fundamental Advantages Over All Alternatives

Rangzen possesses **three architectural innovations** that make it uniquely suited for Iran 2026, advantages that cannot be retrofitted into any existing tool:

YBD:  **0. Anonymity - participants in the network are anonymous -- safe against retribution...  Yet, while preserving anonymity, dissent leaders (trusted by more real people, who are themseves trusted by more people) get their messages prioritized! This sound like impropable but is mathemtically validatd. 

**1. EPIDEMIC BROADCAST PROPAGATION** — Unlike messaging apps that require you to know who you're sending to, Rangzen lets you broadcast to everyone. Messages spread virally through physical proximity, reaching strangers automatically as people move through crowds. One person can inform thousands without knowing any of their names or phone numbers.

**2. CRYPTOGRAPHIC SOCIAL TRUST FILTERING (PSI-Ca)** — Rangzen automatically detects and suppresses regime propaganda using a breakthrough cryptographic protocol. When your phone meets another, they compute how many mutual friends you have *without revealing who those friends are*. Messages from people with many mutual friends propagate faster; messages from infiltrators (who have few real friendships) get automatically filtered. This is Sybil-defense—the same mathematical principle that protects Bitcoin—applied to protest communication.

**3. PRIORITY-BASED MESSAGE ROUTING** — Not all messages are equal. *"Police arresting protesters at Valiasr Square"* is more urgent than *"Hey, anyone know a good pizza place?"* Rangzen automatically prioritizes critical safety information based on social trust, ensuring that in bandwidth-constrained scenarios (when hundreds of phones are trying to connect simultaneously), the most important messages get through first.

A comprehensive technical evaluation (detailed in Section 5 and Appendix A) demonstrates that **no existing tool—not Briar, Bridgefy, Session, nor any mesh networking solution—possesses these three capabilities simultaneously.** Briar, the most mature alternative, is fundamentally a point-to-point messaging system without broadcast capability or spam filtering. Bridgefy lacks anonymity and has known security vulnerabilities. Session requires internet connectivity. LoRa mesh requires specialized hardware. **Rangzen is the only system architected from first principles for anonymous, resilient, broadcast dissent communication during total infrastructure blackout.**

### Technical Leadership: Yahel Ben-David, Ph.D

The project's original co-author and architect, ** Yahel Ben-David**, is leading this revival effort. Ben-David holds a Ph.D. in Electrical Engineering and Computer Sciences from UC Berkeley, where he **coined the term "dissent networking"** and co-authored the original Rangzen research paper under advisor Eric Brewer (Google VP, inventor of the CAP Theorem). His dissertation, *"Connecting the Last Billion,"* established theoretical foundations for communication systems in adversarial environments.

**Beyond academia, Dr. Ben-David has two decades of hands-on deployment experience in exactly the environments Rangzen targets:**

- **Founded AirJaldi (2005–2011)**: Wireless ISP serving 400,000+ users in Indian Himalayas, including the Tibetan government-in-exile in Dharamsala—built critical communications infrastructure where none existed, under politically sensitive conditions
- **Executive Director, De Novo Group (2008–present)**: Manages multimillion-dollar ICTD projects deploying networks in developing regions and conflict zones across Africa, Asia, Latin America
- **Military Service (Lebanon, 1980s)**: Israeli Defense Forces combat operations—understands adversarial threat models from lived experience
- **Enterprise Security (1993–2001)**: Co-founded Xpert Group, designed networks for Fortune 500 companies and governments. VP Security positions at multiple firms.
- **UC Berkeley TIER Group (2009–2015)**: Technology and Infrastructure for Emerging Regions—published extensively on rural networking, security in developing contexts

**This combination is exceptionally rare.** Most academic projects fail in deployment because researchers don't understand operational realities. Most practitioner-built tools lack theoretical soundness and fall to sophisticated attacks. Dr. Ben-David has both the mathematical rigor to validate cryptographic protocols *and* the field experience to navigate hostile deployment environments. He has worked with dissidents, activists, and governments-in-exile. He understands not just how the technology works, but how it must *fail gracefully* under adversarial conditions.

### AI-Accelerated Development: Why 2016 Code Obsolescence Is Irrelevant

**The technical obsolescence of the 2016 codebase is nearly irrelevant** with modern AI-assisted development tools. Dr. Ben-David has access to state-of-the-art AI coding agents capable of translating Rangzen's validated cryptographic protocols and social trust algorithms into modern Android 14+ and iOS 17+ implementations **within days!**.

Here's why this works: The original 17,000 lines of Java code serve as a **precise specification**—the algorithms, protocol state machines, and security properties are fully documented in both the code and the peer-reviewed academic paper YBD: - make a clickabnle link:(Lerner et al., 2016, arXiv:1612.03371). The hard intellectual work (protocol design, threat model analysis, cryptographic proofs, simulation validation) was completed in 2015-2016 and is **timeless**. What has changed is merely the Android API surface and iOS development requirements—translation work that modern AI excels at.

**Concrete example:** The PSI-Ca cryptographic protocol implementation in the original code uses Java's built-in Diffie-Hellman primitives. Modern Android uses the same cryptographic operations through slightly different API calls. An AI agent can:
1. Parse the original implementation to extract the mathematical operations
2. Look up current Android 14 cryptographic APIs
3. Generate equivalent modern code
4. Write comprehensive unit tests to validate equivalence

What once required a senior Android cryptography engineer weeks of careful porting can now be done in hours, with Dr. Ben-David providing architectural guidance and security review. The AI doesn't need to *understand* elliptic curve cryptography—it just needs to translate API calls while preserving mathematical semantics. **Dr. Ben-David provides the understanding; AI provides the velocity.**


### Time-Critical Window: This is happening now! 

**This is not an academic exercise—it's a time-critical deployment opportunity.** Iran's blackout is planned to extend through March 20, 2026 (Iranian New Year), providing a short window for a technology specifically designed for this exact threat model. The decision to revive Rangzen versus contributing to existing projects hinges on one question: **Are Rangzen's architectural innovations worth the development investment?**

This proposal demonstrates the answer is **unequivocally yes**. The technical analysis in Section 5 shows that Rangzen's epidemic broadcast model, PSI-Ca social trust, and priority routing represent fundamental design innovations that cannot be replicated by patching existing tools. For the Iran 2026 use case—mass protest coordination during total infrastructure blackout with active state-level infiltration—Rangzen is architecturally superior to all alternatives.

Yahel is going to start the refactoring of the old code to modern Android tomorrow, January 19th, at his own expense and time. 
The new App would also have a QA/testing checkbox (unchecked by default) - volunteers testing the App, will enable that feature to provide automatic-feedback about crashes, bugs, and especially message propegation dynamics. While in QA mode, the message propgation itself would NOT use Internet (Cellular or WiFI) to propegate messages, as a simulation of the expected scenario in Iran. The Internet would only be used for technical feedback for a rapid refinement of the code. 

---

How can you help:

The two key areas are:
1. Distribution in Iran.
2. Large-scale QA and refinement of the code, through a large network of volunteers to run the code on their phones. 

If you have the ability to contribute to either of these key aspects, please get in touch. 
While we have some ideas, connections and resources to address both aspects, these are the two challenging pillars. 
Naturally #1 is even more sensitive.

YBD: Open a Protonmail account for this project. 

\newpage

## TABLE OF CONTENTS

1. **Context: The Iran Crisis and Dissent Networking Needs**
2. **Project Leadership: Dr. Yahel Ben-David**
YBD: Let's make this a project of De Novo Group - include the basic details, 501(c)3 in California that is highly reputable with a track record and robust leadership.  Lower the weight on Yahell as an individual and focus on De Novo Group as an organization. 
3. **The Groundbreaking Technology: How Rangzen Actually Works**
4. **Technical Foundation: The Rangzen Architecture**
5. **Comparative Analysis: Why Rangzen Over Alternatives**
6. **Development Plan: AI-Accelerated Revival**
7. **Deployment Strategy and Impact**
8. **Resource Requirements and Timeline**
9. **Call to Action**

**Appendices:**
- Appendix A: Complete Technical Comparison (Rangzen vs. Briar, Bridgefy, Session, LoRa)
- Appendix B: Original Research Paper Summary (arXiv:1612.03371)
- Appendix C: Simulation Results and Performance Metrics
- Appendix D: Security Threat Model and Cryptographic Protocols
- Appendix E: AI-Assisted Development Methodology

---

\newpage

## 1. CONTEXT: THE IRAN CRISIS AND DISSENT NETWORKING NEEDS

### 1.1 The Current Situation

On January 8, 2026, the Iranian government initiated what internet monitoring organizations describe as the **most sophisticated and severe internet blackout in the country's history**. This shutdown occurred on day 12 of nationwide protests that began December 28, 2025, sparked by economic collapse in Tehran's Grand Bazaar. The uprising has been characterized as **the largest challenge to the Islamic Republic since the 1979 revolution**.

**Key Facts (as of January 18, 2026):**
- **Scope:** 92 million residents disconnected from all internet services
- **Duration:** Government officials state connectivity will not return before March 20, 2026 (Nowruz/Iranian New Year)—potentially permanent
- **Technology sophistication:** Advanced whitelisting, TLS/DNS protocol interference, active Starlink satellite blocking
- **Human cost:** Reports indicate 2,000+ protesters killed in 48 hours during peak crackdown (January 8-10); total casualties likely much higher but unverified due to communication blackout
- **Communication infrastructure:** 
  - Internet: 97% reduction from normal levels
  - Cellular data: Blocked nationwide
  - SMS: Sporadic availability, heavily monitored
  - Landline phones: Intermittent service
  - Starlink: Government actively jamming signals despite diaspora distribution efforts
  - VPN/Tor: Ineffective—regime blocking at protocol level, not just endpoint filtering

### 1.2 Understanding Modern Internet Blackouts

**For non-technical readers:** Most people understand censorship as "blocking Facebook" or "banning Twitter." Iran's blackout is categorically different—it's the digital equivalent of cutting every telephone line, destroying every radio tower, and jamming every satellite in a city of 92 million people simultaneously.

**How modern internet works (simplified):**
1. Your phone connects to a cell tower (for cellular data) or WiFi router
2. That tower/router connects through cables to an Internet Service Provider (ISP)
3. Your ISP connects to other ISPs through international fiber optic cables
4. Data routes through this interconnected web to reach the destination server
5. Response travels back through the same path

**What Iran did:**
- Ordered all ISPs to stop routing international traffic (Border Gateway Protocol manipulation)
- Disabled cellular data nationwide (control through state telecom companies)
- Interfered with core internet protocols (TLS, DNS) to break VPNs and circumvention tools
- Actively jammed Starlink satellite signals in urban areas
- Left minimal "whitelisted" access for government officials only (~3% connectivity)

**Result:** Traditional communication tools—WhatsApp, Telegram, Signal, Twitter, email—*all become completely useless* because they require infrastructure that no longer exists or is under complete state control.

### 1.3 Why This Is Different From Previous Blackouts

Iran has imposed internet restrictions before (2009 Green Movement, 2019 fuel protests), but January 2026 represents a **qualitative escalation:**

**2019 "Bloody November" Blackout:**
- Duration: 5 days (November 16-23, 2019)
- Scope: ~93% internet shutdown
- Casualties: ~1,500 killed (Amnesty International estimate)
- Technical sophistication: Basic BGP route withdrawal
- Circumvention: VPNs, Tor, and satellite connections partially effective

**2026 Current Blackout:**
- Duration: 10+ days and counting (planned through March = 10+ weeks)
- Scope: 97%+ shutdown with "absolute digital isolation" strategy
- Casualties: 2,000+ in first 48 hours alone (unverified; likely much higher)
- Technical sophistication: Protocol-level interference (TLS/DNS manipulation), Starlink jamming, whitelisting instead of blacklisting
- Circumvention: Traditional tools largely ineffective

**FilterWatch (internet monitoring organization) assessment:** *"State media and government spokespersons have already signaled that this is a permanent shift, warning that unrestricted access will not return after 2026."* Iran is pursuing **"Absolute Digital Isolation"**—complete control of information flow, similar to North Korea's model.

### 1.4 The Technical Challenge

Iran's blackout represents a **worst-case scenario** for dissent communication, combining multiple adversarial conditions simultaneously:

**Infrastructure Constraints:**
1. No internet access: Cannot use servers, cloud services, web-based tools
2. No cellular data: Cannot use 4G/5G networks for connectivity
3. SMS unreliable: Sporadic availability, heavily monitored when functional
