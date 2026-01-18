---
title: "Dissent-Networking: RANGZEN REVIVAL PROJECT"
subtitle: "Circumventing Internet Blackouts in Iran"
author: "Yahel Ben-David.Ph.D - Exceutive Director - De Novo Group"
date: "January 18, 2026"
version: "0.2"
---

# DISSENT-NETWORKING: RANGZEN REVIVAL PROJECT
## Circumventing Internet Blackouts in Iran
### A De Novo Group Initiative

**January 18, 2026 | Version 0.2**  
**Lead Organization: De Novo Group (501(c)(3))**  
**Technical Lead: Yahel Ben-David, Ph.D**

---

## EXECUTIVE SUMMARY

As Iran enters its second week of the most severe internet blackout in its history—disconnecting 92 million residents during the largest uprising since the 1979 Islamic Revolution—the need for infrastructure-independent communication has never been more urgent. This proposal from **De Novo Group**, a California-based 501(c)(3) nonprofit with extensive experience deploying critical communications infrastructure in conflict zones and developing regions, outlines the revival of **Rangzen / Murmur)**, a groundbreaking anonymous micro-blogging system specifically designed for this scenario.

### The Groundbreaking Technology: Communication Without Infrastructure

**For most people, the idea of sending messages without internet, cellular data, or WiFi networks seems impossible.** We've been conditioned to believe that communication requires infrastructure—cell towers, fiber optic cables, satellites, or at minimum, a WiFi router. **Rangzen shatters this assumption entirely.**

**Imagine this:** You're at a protest in Tehran. The government has shut down the internet, disabled cellular networks, and even blocked SMS. Yet you can still send a message that says *"Police blocking Azadi Square—alternate route via Valiasr Street"* and within minutes, that message reaches thousands of protesters across the city. **No cell towers. No internet. No infrastructure whatsoever.** Just the smartphones already in everyone's pockets.

**How is this possible?** Rangzen turns your phone into both a radio transmitter and a living piece of the network itself. Using the same Bluetooth technology that connects your wireless headphones and the same WiFi Direct that lets you share photos between phones, Rangzen creates what researchers call a **"Delay-Tolerant Mesh Network"**—a decentralized web of devices that pass messages from person to person, like a high-tech version of passing notes in class, except it happens automatically, invisibly, and can reach thousands of people.

**Here's the jaw-dropping part:** When two Rangzen users walk past each other on the street—even complete strangers—their phones automatically detect each other, connect, and exchange hundreds of messages. Your phone becomes a relay station. If you received a message about protest locations from someone downtown, and you walk to a different neighborhood, your phone automatically shares that message with everyone you pass. Those people's phones then share it with everyone *they* pass.

**Even more powerful:** A person traveling on a bus between two cities becomes a carrier bridging otherwise isolated communities. Messages collected in Tehran during the morning ride reach Isfahan in the evening, and vice versa—connecting partitioned protest networks across geographic distances. This delay-tolerant networking means the mesh heals around disruptions and spans gaps that would break traditional systems.

This isn't theoretical. The original Rangzen research team at UC Berkeley (2015-2016) built a working prototype funded by a **$2M U.S. State Department grant to De Novo Group** that ran on ordinary Android phones and validated the propagation mathematics through computer simulations using real mobility data from cities like San Francisco and Milan. The physics works. The cryptography is sound. The code ran successfully and underwent third-party security audit by iSEC. What was missing was the political will and deployment resources—until now.

### Four Fundamental Advantages Over All Alternatives

Rangzen possesses **four architectural innovations** that make it uniquely suited for Iran 2026—advantages that cannot be retrofitted into any existing tool:

**1. COMPLETE ANONYMITY** — Participants in the Rangzen network are anonymous, providing critical protection against regime identification and retribution. Users cannot be identified through their messages or network participation. Yet—and this sounds improbable but is mathematically validated—while preserving anonymity, messages from trusted dissent leaders (those trusted by more real people, who are themselves trusted by more people) are automatically prioritized and propagate faster through the network.

**2. EPIDEMIC BROADCAST PROPAGATION** — Unlike messaging apps that require you to know who you're sending to, Rangzen lets you broadcast to everyone. Messages spread virally through physical proximity, reaching strangers automatically as people move through crowds. One person can inform thousands without knowing any of their names or phone numbers.

**3. CRYPTOGRAPHIC SOCIAL TRUST FILTERING (PSI-Ca)** — Rangzen automatically detects and suppresses regime propaganda using a breakthrough cryptographic protocol. When your phone meets another, they compute how many mutual friends you have *without revealing who those friends are*. Messages from people with many mutual friends propagate faster; messages from infiltrators (who have few real friendships) get automatically filtered. This is Sybil-defense—the same mathematical principle that protects Bitcoin—applied to protest communication.

**4. PRIORITY-BASED MESSAGE ROUTING** — Not all messages are equal. *"Police arresting protesters at Valiasr Square"* is more urgent than casual conversation. Rangzen automatically prioritizes critical safety information based on social trust, ensuring that in bandwidth-constrained scenarios (when hundreds of phones are trying to connect simultaneously), the most important messages get through first.

A comprehensive technical evaluation demonstrates that **no existing tool—not Briar, Bridgefy, Session, nor any mesh networking solution—possesses these four capabilities simultaneously.** Briar is fundamentally a point-to-point messaging system without broadcast capability or spam filtering. Bridgefy lacks anonymity and has known security vulnerabilities. Session requires internet connectivity. LoRa mesh requires specialized hardware. **Rangzen is the only system architected from first principles for anonymous, resilient, broadcast dissent communication during total infrastructure blackout.**

### Time-Critical Window: This Is Happening Now

**This is not an academic exercise—it's a time-critical deployment opportunity.** Iran's blackout is planned to extend through March 20, 2026 (Iranian New Year), providing a critical window for a technology specifically designed for this exact threat model.

**Development begins January 19, 2026** The technical analysis demonstrates that Rangzen's epidemic broadcast model, PSI-Ca social trust, and priority routing represent fundamental design innovations that cannot be replicated by patching existing tools. For the Iran 2026 use case—mass protest coordination during total infrastructure blackout with active state-level infiltration—Rangzen is architecturally superior to all alternatives.

---

## THE ASK: HOW YOU CAN HELP

**We need your help in two critical areas:**

### 1. Distribution in Iran
We need connections to networks capable of distributing the application inside Iran during the blackout. This includes:
- Diaspora communities with family connections
- NGOs with established Iran operations
- Journalists and media organizations with Iran presence
- Underground distribution networks
* We are already in communication with relevant entities that wish to remain anonymous. 

*This is the most sensitive and challenging aspect of the project.*

### 2. Large-Scale QA Volunteers
We need hundreds to thousands of volunteers, ideally in a contained area, like a US-state, or even better SF-Bay-area, to test the application on their phones. Testers will:
- Install the app and enable QA mode (a checkbox, unchecked by default)
- Go about their daily lives while the app runs in background
- Automatically provide crash reports, bug data, and message propagation analytics

**QA Mode Details:** While in QA mode, message propagation itself does NOT use Internet (cellular or WiFi)—simulating the expected scenario in Iran. Internet connectivity is used only for technical telemetry to enable rapid code refinement.

### Contact Us

If you can contribute to either of these critical areas, please reach out:

📧 **rangzen-revival@protonmail.com**

While De Novo Group has resources and connections to address both aspects, these remain the two most challenging pillars for successful deployment.

---

## TABLE OF CONTENTS

1. **Context: The Iran Crisis**
2. **Organization: De Novo Group**
3. **The Technology: How Rangzen Works**
4. **Technical Foundation**
5. **Comparative Analysis vs Alternatives**
6. **Development Plan**
7. **Deployment Strategy**
8. **Resources & Timeline**
9. **THE ASK - How You Can Help**

**Appendices:**
- Appendix A: Complete Technical Comparison (Rangzen vs. Briar, Bridgefy, Session, LoRa)
- Appendix B: Original Research Paper Summary ([arXiv:1612.03371](https://arxiv.org/abs/1612.03371))
- Appendix C: Simulation Results and Performance Metrics
- Appendix D: Security Threat Model and Cryptographic Protocols

---

\newpage

## 1. CONTEXT: THE IRAN CRISIS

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

| Aspect | 2019 "Bloody November" | 2026 Current Crisis |
|--------|------------------------|---------------------|
| Duration | 5 days | 10+ weeks planned |
| Scope | ~93% shutdown | 97%+ "absolute isolation" |
| Casualties | ~1,500 killed | 2,000+ in first 48 hours |
| Sophistication | Basic BGP withdrawal | Protocol-level interference, Starlink jamming |
| Circumvention | VPNs partially effective | Traditional tools ineffective |

**FilterWatch assessment:** *"State media and government spokespersons have already signaled that this is a permanent shift, warning that unrestricted access will not return after 2026."* Iran is pursuing **"Absolute Digital Isolation"**—complete control of information flow, similar to North Korea's model.

### 1.4 The Technical Challenge

Iran's blackout represents a **worst-case scenario** for dissent communication, combining multiple adversarial conditions:

**Infrastructure Constraints:**
1. No internet access: Cannot use servers, cloud services, web-based tools
2. No cellular data: Cannot use 4G/5G networks for connectivity
3. SMS unreliable: Sporadic availability, heavily monitored when functional
4. Satellite jamming: Starlink and other satellite services actively blocked

**Adversarial Conditions:**
1. Active state surveillance of any remaining communication channels
2. Infiltration attempts by regime agents
3. Disinformation campaigns to confuse and demoralize protesters
4. Physical danger to anyone identified as organizing protests

**Required Solution Properties:**
- Must work without ANY infrastructure (internet, cellular, satellite)
- Must be anonymous to protect users from identification
- Must resist infiltration and propaganda injection
- Must prioritize critical safety information
- Must work on existing smartphones without special hardware

**Rangzen was specifically designed to meet ALL of these requirements.**

---

\newpage

## 2. ORGANIZATION: DE NOVO GROUP

### 2.1 About De Novo Group

**De Novo Group** is a California-based 501(c)(3) nonprofit organization with nearly two decades of experience deploying critical communications infrastructure in developing regions and conflict zones worldwide.

**Organization Details:**
- **Legal Status:** 501(c)(3) tax-exempt nonprofit
- **Location:** California, USA
- **Founded:** 2008
- **Focus Areas:** Information and Communication Technologies for Development (ICTD), rural connectivity, dissent networking, humanitarian technology

### 2.2 Track Record

De Novo Group has managed multimillion-dollar projects deploying communications networks across Africa, Asia, and Latin America, including:

**Major Accomplishments:**
- **$2M U.S. State Department Grant (2014-2016):** Funded the original Murmur/Rangzen Android application development, including third-party security audit by iSEC Partners
- **Rural Connectivity Projects:** Deployed wireless networks serving hundreds of thousands of users in regions with no existing infrastructure
- **Conflict Zone Operations:** Successfully operated in politically sensitive environments requiring security-conscious deployment practices
- **Academic Partnerships:** Collaborated with UC Berkeley's TIER Group (Technology and Infrastructure for Emerging Regions) on peer-reviewed research

### 2.3 Leadership

**Executive Director: Dr. Yahel Ben-David**

Dr. Ben-David holds a Ph.D. in Electrical Engineering and Computer Sciences from UC Berkeley (2015), where he **coined the term "dissent networking"** and co-authored the original Rangzen research paper ([arXiv:1612.03371](https://arxiv.org/abs/1612.03371)) under advisor Eric Brewer (Google VP, inventor of the CAP Theorem). His dissertation, *"Connecting the Last Billion,"* established theoretical foundations for communication systems in adversarial environments.

**Operational Experience:**
- **Founded AirJaldi (2005–2011):** Wireless ISP serving 400,000+ users in Indian Himalayas, including the Tibetan government-in-exile in Dharamsala—built critical communications infrastructure where none existed, under politically sensitive conditions
- **Executive Director, De Novo Group (2008–present):** Manages multimillion-dollar ICTD projects across Africa, Asia, and Latin America
- **UC Berkeley TIER Group (2009–2015):** Published extensively on rural networking and security in developing contexts
- **Enterprise Security Background:** Co-founded Xpert Group; VP Security positions at multiple firms; designed networks for Fortune 500 companies and governments

**Board of Directors:**
- Experienced professionals in nonprofit governance, technology, and international development
- Oversight ensures accountability and responsible use of resources
- Track record of successful project delivery and financial stewardship

### 2.4 Why De Novo Group for This Project

**Unique Qualifications:**
1. **Original developers:** De Novo Group received the State Department funding that built the original Murmur application
2. **Technical expertise:** Dr. Ben-David co-authored the peer-reviewed research and understands the cryptographic protocols intimately
3. **Deployment experience:** Two decades of operating in challenging environments, including politically sensitive regions
4. **Established infrastructure:** Existing nonprofit structure, financial accountability, and operational capacity
5. **Security consciousness:** Experience working with dissidents, activists, and governments-in-exile

Most academic projects fail in deployment because researchers don't understand operational realities. Most practitioner-built tools lack theoretical soundness and fall to sophisticated attacks. De Novo Group has both the mathematical rigor to validate cryptographic protocols *and* the field experience to navigate hostile deployment environments.

---

\newpage

## 3. THE TECHNOLOGY: HOW RANGZEN WORKS

### 3.1 The Core Concept: Delay-Tolerant Mesh Networking

Traditional messaging requires a continuous path between sender and receiver—like a phone call where both parties must be connected simultaneously through cell towers and internet infrastructure. Rangzen works fundamentally differently.

**Delay-Tolerant Networking (DTN)** allows messages to propagate even when no continuous path exists. Messages hop from device to device, waiting for opportunities to spread further. This is the same principle used by NASA to communicate with deep space probes, where signals may take hours or days to reach their destination.

**How Rangzen implements DTN:**

```
┌─────────────────────────────────────────────────────────────────┐
│                    RANGZEN MESSAGE FLOW                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   [User A]  ──Bluetooth──>  [User B]  ──WiFi Direct──>  [User C]│
│      │                         │                           │    │
│      │                    (walks to                   (takes    │
│      │                     new area)                   bus)     │
│      │                         │                           │    │
│      v                         v                           v    │
│   [User D]                 [User E]                    [User F] │
│      │                         │                           │    │
│      └─────────────────────────┴───────────────────────────┘    │
│                                                                 │
│   Result: Message from User A reaches Users B-F without any     │
│   central infrastructure, even across different neighborhoods   │
│   and cities.                                                   │
└─────────────────────────────────────────────────────────────────┘
```

### 3.2 Physical Layer: How Phones Connect

Rangzen uses two built-in smartphone radios that work without cellular or WiFi infrastructure:

**Bluetooth Low Energy (BLE):**
- Range: ~10-30 meters
- Power: Very low battery consumption
- Use: Discovery—finding nearby Rangzen users
- Works: In crowds, public transit, markets, anywhere people gather

**WiFi Direct:**
- Range: ~50-100 meters
- Speed: Fast data transfer
- Use: Message exchange—transferring hundreds of messages in seconds
- Works: Peer-to-peer without any WiFi router or access point

**Connection Sequence:**
1. Phone continuously broadcasts BLE beacon identifying itself as Rangzen user
2. When two Rangzen phones come within range, they detect each other
3. Phones establish WiFi Direct connection (takes 2-3 seconds)
4. Phones exchange all new messages (takes 3-7 seconds depending on volume)
5. Connection closes; phones continue scanning for new contacts

**This happens automatically, invisibly, without user intervention.**

### 3.3 The Inter-City Bridge: Human Carriers

One of Rangzen's most powerful features is how it leverages human mobility to bridge geographic gaps:

**Scenario: Tehran to Isfahan**

```
Morning in Tehran:                    Evening in Isfahan:
┌──────────────────┐                 ┌──────────────────┐
│ Protesters share │                 │ Messages from    │
│ messages about   │                 │ Tehran arrive    │
│ police movements │                 │ with bus         │
│        ↓         │                 │ passengers       │
│ [Bus Passenger]  │ ══════════════> │        ↓         │
│ receives 500     │   8-hour ride   │ Isfahan protests │
│ messages         │                 │ now informed     │
└──────────────────┘                 └──────────────────┘
```

A single person traveling between cities carries hundreds of messages in their phone's Rangzen database. Upon arrival, those messages automatically propagate to the local network. **No internet required. No coordination needed. Just people moving through their daily lives.**

This is why the system is called "delay-tolerant"—messages may take hours or days to reach distant locations, but they *do* reach them, carried by the natural movement of people.

### 3.4 The Four Key Innovations

**INNOVATION 0: Complete Anonymity**

Users are identified only by cryptographic keys, not names or phone numbers. Messages cannot be traced back to real identities. The network cannot be mapped to identify participants. Yet trusted voices still emerge through the social trust mechanism.

**INNOVATION 1: Epidemic Broadcast**

Unlike WhatsApp/Signal where you message specific people, Rangzen broadcasts to everyone. Every message propagates to every reachable user. This is essential for protest coordination where you need to inform strangers, not just friends.

**INNOVATION 2: PSI-Ca Social Trust (Sybil Defense)**

The regime's obvious attack: flood the network with fake accounts spreading disinformation. Rangzen defeats this using Private Set Intersection with Cardinality (PSI-Ca):

```
┌─────────────────────────────────────────────────────────────────┐
│                    PSI-Ca TRUST CALCULATION                     │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│   Phone A has friends: {Alice, Bob, Carol, Dave, Eve}           │
│   Phone B has friends: {Bob, Carol, Frank, Grace}               │
│                                                                 │
│   PSI-Ca computes: "You have 2 mutual friends"                  │
│   WITHOUT revealing: WHO those friends are                      │
│                                                                 │
│   Result: Messages from people with many mutual friends         │
│   (real community members) propagate faster than messages       │
│   from accounts with few connections (likely regime agents)     │
└─────────────────────────────────────────────────────────────────┘
```

**INNOVATION 3: Priority-Based Routing**

When bandwidth is limited (hundreds of phones trying to connect simultaneously), Rangzen prioritizes:
1. Messages from highly-trusted sources (many mutual friends)
2. Recent messages over old ones
3. Safety-critical content markers

This ensures *"Police blocking Azadi Square"* gets through before casual messages.

---

\newpage

## 4. TECHNICAL FOUNDATION

### 4.1 Original Research

Rangzen's design is documented in peer-reviewed academic research:

**Primary Paper:** Lerner, A., Ben-David, Y., Winkelmann, A., & Brewer, E. (2016). *"Rangzen: Delay-Tolerant Networking for Circumventing Communications Blackouts"* ([arXiv:1612.03371](https://arxiv.org/abs/1612.03371))

**Key Findings:**
- Simulations using real mobility data from San Francisco and Milan
- Message propagation reaches 80-90% of users within 24-48 hours
- PSI-Ca protocol successfully filters Sybil attacks with up to 10x fake accounts
- Battery consumption acceptable for multi-day operation

### 4.2 Original Implementation

**Murmur Android Application (2015-2016):**
- ~17,000 lines of Java code
- Funded by $2M U.S. State Department grant to De Novo Group
- Third-party security audit by iSEC Partners
- Successfully tested on Android 5.x devices
- **Open Source Repository:** [github.com/DNG-old-account/rangzen-production](https://github.com/DNG-old-account/rangzen-production)
- *Note: The original app is no longer available on Google Play Store due to Android API obsolescence*

**Codebase Status:**
- Original code: Functional but targeting obsolete Android APIs
- Cryptographic protocols: Mathematically sound, implementation valid
- Architecture: Well-documented, suitable for modernization

### 4.3 Modernization Requirements

**Android Updates Needed:**
- Target Android 14+ (API level 34)
- Modern Bluetooth LE APIs (BluetoothLeScanner, BluetoothLeAdvertiser)
- WiFi Direct updates for Android 10+ privacy changes
- Background execution handling for Android 12+ restrictions
- Battery optimization exemption handling

**iOS Development (New):**
- Swift/SwiftUI implementation
- Core Bluetooth for BLE operations
- MultipeerConnectivity framework for device-to-device communication
- Background App Refresh and BGTaskScheduler for persistent operation

### 4.4 Security Properties

**Anonymity Guarantees:**
- No phone numbers or real names stored
- Cryptographic identities only
- No central server with user database
- Network topology cannot be reconstructed from captured devices

**Cryptographic Protocols:**
- PSI-Ca: Private Set Intersection with Cardinality
- Diffie-Hellman key exchange for secure connections
- Message authentication to prevent tampering
- Forward secrecy for connection establishment

**Attack Resistance:**
- Sybil attacks: Mitigated by PSI-Ca social trust
- Man-in-the-middle: Cryptographic authentication
- Traffic analysis: No central aggregation point
- Device seizure: No identifying information stored

---

\newpage

## 5. COMPARATIVE ANALYSIS VS ALTERNATIVES

### 5.1 Why Not Use Existing Tools?

We evaluated all major alternatives against Iran 2026 requirements:

| Feature | Rangzen | Briar | Bridgefy | Signal | LoRa Mesh |
|---------|---------|-------|----------|--------|-----------|
| Works offline | ✅ | ✅ | ✅ | ❌ | ✅ |
| Broadcast messaging | ✅ | ❌ | ✅ | ❌ | ✅ |
| Anonymous | ✅ | Partial | ❌ | ❌ | ✅ |
| Spam/Sybil defense | ✅ | ❌ | ❌ | N/A | ❌ |
| No special hardware | ✅ | ✅ | ✅ | ✅ | ❌ |
| Priority routing | ✅ | ❌ | ❌ | N/A | ❌ |
| Audited security | ✅ | ✅ | ❌* | ✅ | Varies |

*Bridgefy had critical vulnerabilities discovered in 2020

### 5.2 Detailed Comparison

**Briar:**
- ✅ Excellent security, open source, audited
- ❌ Point-to-point only—cannot broadcast to strangers
- ❌ No spam filtering—would be overwhelmed by regime disinformation
- ❌ Limited mesh capability—primarily Tor-based

**Bridgefy:**
- ❌ Critical security vulnerabilities (disclosed 2020)
- ❌ No anonymity—users identified by phone number
- ❌ Proprietary, closed source
- ❌ Company has cooperated with authorities in past

**Signal:**
- ✅ Excellent encryption
- ❌ Requires internet—completely useless during blackout
- ❌ Requires phone numbers—no anonymity

**LoRa/Meshtastic:**
- ✅ Long range, good for rural areas
- ❌ Requires specialized hardware—cannot deploy at scale in Iran
- ❌ No Sybil defense

### 5.3 The Unique Rangzen Advantage

**No existing tool combines:**
1. Infrastructure-independent operation
2. Anonymous broadcast messaging
3. Cryptographic spam/infiltrator filtering
4. Priority-based routing for critical messages

These features are architectural—they cannot be added to existing tools without fundamental redesign. Rangzen was purpose-built for this exact scenario.

---

\newpage

## 6. DEVELOPMENT PLAN

### 6.1 AI-Accelerated Development

**The technical obsolescence of the 2016 codebase is nearly irrelevant** with modern AI-assisted development tools. Dr. Ben-David has access to state-of-the-art AI coding agents capable of translating Rangzen's validated cryptographic protocols and social trust algorithms into modern implementations **within days**.

**Why this works:** The original 17,000 lines of Java code serve as a **precise specification**—the algorithms, protocol state machines, and security properties are fully documented in both the code and the peer-reviewed academic paper. The hard intellectual work (protocol design, threat model analysis, cryptographic proofs, simulation validation) was completed in 2015-2016 and is **timeless**. What has changed is merely the Android API surface and iOS development requirements—translation work that modern AI excels at.

**Concrete example:** The PSI-Ca cryptographic protocol implementation uses standard Diffie-Hellman primitives. Modern Android uses the same operations through slightly different API calls. An AI agent can:
1. Parse the original implementation to extract the mathematical operations
2. Look up current Android 14 cryptographic APIs
3. Generate equivalent modern code
4. Write comprehensive unit tests to validate equivalence

**Dr. Ben-David provides the cryptographic understanding and security review; AI provides development velocity.**

### 6.2 Development Timeline

**Phase 1: Core Modernization (Week 1-2)**
- Port Bluetooth LE scanning/advertising to Android 14 APIs
- Update WiFi Direct implementation for modern Android
- Implement background execution for Android 12+
- Basic iOS prototype using MultipeerConnectivity

**Phase 2: Protocol Implementation (Week 2-3)**
- PSI-Ca social trust protocol on both platforms
- Message storage and propagation logic
- Priority routing implementation
- Cross-platform interoperability testing

**Phase 3: QA Infrastructure (Week 3-4)**
- QA mode telemetry system
- Crash reporting and analytics
- Message propagation tracking (QA mode only)
- Volunteer coordination platform

**Phase 4: Hardening (Week 4-6)**
- Security review of new implementation
- Battery optimization
- Edge case handling
- Performance tuning for high-density scenarios

### 6.3 QA Mode Architecture

The application includes a QA mode (checkbox, unchecked by default) for volunteer testers:

**What QA Mode Does:**
- Collects crash reports and bug data
- Tracks message propagation timing (anonymized)
- Reports battery consumption metrics
- Logs connection success/failure rates

**What QA Mode Does NOT Do:**
- Does NOT use internet for message propagation (simulates Iran scenario)
- Does NOT collect message content
- Does NOT identify users or their locations

**Internet usage in QA mode is limited to technical telemetry only.**

---

\newpage

## 7. DEPLOYMENT STRATEGY

### 7.1 Distribution Challenge

The primary obstacle is getting the application onto phones inside Iran during a total internet blackout.

**Distribution Channels Under Evaluation:**

1. **Diaspora Networks:** Iranian communities abroad with family connections inside Iran
2. **Physical Media:** USB drives, SD cards smuggled across borders
3. **Bluetooth Seeding:** Distribute near border crossings, airports
4. **Pre-positioned:** Get app installed before blackout intensifies
5. **NGO Channels:** Organizations with existing Iran presence
6. **Journalist Networks:** Media organizations with sources inside Iran

### 7.2 Bootstrapping the Network

Rangzen requires a critical mass of users before message propagation becomes effective. Strategy for achieving density:

**Phase 1: Seed Users**
- Target: 1,000-5,000 committed users in major cities
- Method: Trusted distribution through verified channels
- Focus: Tehran, Isfahan, Mashhad, Tabriz

**Phase 2: Organic Growth**
- Seed users share with trusted contacts
- App includes secure sharing mechanism (Bluetooth transfer)
- Word-of-mouth within protest networks

**Phase 3: Critical Mass**
- Target: 50,000+ users nationwide
- At this density, simulations show 80-90% message propagation within 24-48 hours
- Network becomes self-sustaining

### 7.3 Operational Security

**For Distribution Volunteers:**
- Compartmentalized knowledge—no single point of failure
- Secure communication channels for coordination
- Plausible deniability where possible
- No records linking volunteers to distribution

**For End Users in Iran:**
- App disguised with innocuous name/icon
- No identifying information stored
- Panic button to quickly delete app and data
- Works with phone in airplane mode

---

\newpage

## 8. RESOURCES & TIMELINE

### 8.1 Development Resources

**Immediate (Self-Funded):**
- Dr. Ben-David begins development January 19, 2026, at personal expense
- AI-assisted development tools (already available)
- Existing De Novo Group infrastructure

**Needed:**
- Additional mobile developers for iOS parallel track
- Security auditor for review before deployment
- Server infrastructure for QA telemetry
- Volunteer coordination resources

### 8.2 Timeline

| Week | Milestone |
|------|-----------|
| Week 1 (Jan 19-25) | Core Android modernization complete |
| Week 2 (Jan 26-Feb 1) | PSI-Ca protocol ported, basic iOS |
| Week 3 (Feb 2-8) | QA infrastructure, volunteer testing begins |
| Week 4 (Feb 9-15) | Cross-platform testing, bug fixes |
| Week 5 (Feb 16-22) | Security review, hardening |
| Week 6 (Feb 23-Mar 1) | Distribution preparation |
| Week 7+ (Mar 1-20) | Deployment, monitoring, iteration |

**Target:** Deployable application before March 20, 2026 (Nowruz)

### 8.3 Budget Estimate

**Minimum Viable Deployment:**
- Development: Self-funded by Dr. Ben-David
- QA Infrastructure: ~$5,000 (cloud services for telemetry)
- Security Audit: ~$15,000-25,000 (abbreviated review)
- Distribution: Volunteer-based, minimal direct cost

**Enhanced Deployment:**
- Additional developers: $20,000-40,000
- Comprehensive security audit: $50,000+
- Distribution support: Variable
- Ongoing operations: $5,000/month

De Novo Group is prepared to begin work immediately with existing resources. Additional funding would accelerate timeline and increase deployment quality.

---

\newpage

## 9. THE ASK: HOW YOU CAN HELP

### Critical Need #1: Distribution in Iran

**We need connections to networks capable of distributing the application inside Iran.**

If you have:
- Family or trusted contacts inside Iran
- Connections to NGOs operating in Iran
- Relationships with journalists or media with Iran presence
- Knowledge of underground distribution networks
- Experience with similar distribution challenges

**Your help could be the difference between success and failure.**

### Critical Need #2: QA Volunteers

**We need hundreds to thousands of volunteers to test the application.**

Requirements:
- Android phone (initially; iOS coming soon)
- Willingness to install test app
- Live your normal life while app runs in background
- Provide automatic feedback (crashes, bugs, propagation data)

No technical expertise required. The more diverse the testing population (different phones, locations, usage patterns), the more robust the final application.

### How to Help

**Contact us at:**

📧 **rangzen-revival@protonmail.com**

Please indicate:
1. Which area you can help with (distribution / QA / both / other)
2. Relevant experience or connections (keep it vague for security)
3. Your availability and commitment level

**Security Note:** For distribution-related inquiries, we will establish secure communication channels. Initial contact via ProtonMail is acceptable; sensitive details will be handled through additional security measures.

### Other Ways to Support

- **Spread the word:** Share this proposal with people who might help
- **Technical review:** Security researchers, cryptographers welcome to review
- **Funding:** De Novo Group is a 501(c)(3); donations are tax-deductible
- **Connections:** Introduce us to relevant organizations, funders, or experts

---

## CONCLUSION

Iran's 92 million people are experiencing the most severe communications blackout in modern history. Traditional circumvention tools have failed. Rangzen represents a fundamentally different approach—communication without infrastructure, built on mathematically-proven protocols, funded and developed with U.S. government support, and now being revived by the original team.

**The technology exists. The need is urgent. The window is narrow.**

Development begins January 19, 2026. With your help on distribution and testing, we can deploy a working system before the Iranian New Year on March 20.

**Will you help?**

📧 **rangzen-revival@protonmail.com**

---

*De Novo Group is a 501(c)(3) nonprofit organization. EIN: [To be added]*

*For technical details, see the original research: [arXiv:1612.03371](https://arxiv.org/abs/1612.03371)*

*Original open-source codebase: [github.com/DNG-old-account/rangzen-production](https://github.com/DNG-old-account/rangzen-production)*
