<h1 align="center">AIdere</h1>

<p align="center">
  <i>A simple AI desktop companion from weebs for weebs</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/status-Early%20Development-orange?style=flat" alt="Status: Early development">
  <a href="https://www.python.org/"><img src="https://img.shields.io/badge/Python-Primary%20language-3776AB?style=flat&amp;logo=python&amp;logoColor=white" alt="Python"></a>
  <img src="https://img.shields.io/badge/license-PolyForm%20Noncommercial%20License%201.0.0-green?style=flat" alt="License: PolyForm Noncommercial License 1.0.0">
  <img src="https://img.shields.io/badge/distribution-free-2EA44F?style=flat" alt="Planned free distribution">
  <a href="CONTRIBUTING.md"><img src="https://img.shields.io/badge/contributions-welcome-46A546?style=flat" alt="Contributions welcome">
</a>
</p>

<!-- Add the offical banner when it's ready right here future me -->

<p align="center">
  <a href="#about-aidere">About</a> ·
  <a href="#planned-features">Features</a> ·
  <a href="#roadmap">Roadmap</a> ·
  <a href="#about-the-team">Team</a> ·
  <a href="#contributing">Contributing</a> ·
  <a href="#license--disclaimer">License</a>
</p>

> [!IMPORTANT]
> Aidere is still in its early stages of development. Most of what you'll find in this README describes what we want to do, not what's already available. There is no public release announced yet.

## About Aidere

Aidere is an AI companion that lives on your desktop. The idea is to have a character that can keep you company while you're working, playing something or just browsing (or doomscrolling) the internet, react to what's happening on your screen and, if you want, help you with things on your PC!

This project started with a rather simple idea from one of our developers, a dream where he could have Sylphiette from *Mushoku Tensei* greet him whenever he turned on his PC or came back after being away. Around the same time, R4in wanted to develop a personal AI agent for his own use, and one of his postgraduate classes gave him another reason to finally do it. So here we are :D

We're initially taking inspiration from *Mushoku Tensei*, but we don't want Aidere to be limited to a single anime or character. One of our main goals is to eventually let people create, import and share their own characters without having to touch the source code.

You shouldn't have to spend hours configuring things just to have your favorite character sitting somewhere on your screen, but if you do enjoy messing around with models, APIs, prompts and agent tools, we also want to give you freedom to do so.

## What we're aiming for

- **Keep it lightweight.** Aidere should be able to run in the background while you're doing other things on your PC, not every action, animation or reaction needs to be decided by an LLM.
- **Keep it simple.** The more advanced features should be optional, we look to maintain a basic companion experience to work with as little setup as possible.
- **Give users a choice.** We want to support different AI providers, local models and custom endpoints or setups, much like the flexibility found in [SillyTavern](https://github.com/SillyTavern/SillyTavern).
- **Respect the user's privacy.** The companion should only have access to the information and tools the user allows it to use, we also want to avoid sending unnecessary data to external services whenever applied, so you don't need to worry on Anthropic or OpenAI breathing at your neck hungry for you data, we don't want that happening to us too.
- **Make it easy to customize.** Eventually, installing a character made by someone in the community should be as simple as importing a compatible package and letting Aidere handle the rest.

## Planned Features

| Category | What we want to implement |
| --- | --- |
| Character | Custom 2D and 3D characters, animations, facial expressions and mouse/touch interactions. |
| Desktop pet | Autonomous movement, interaction with windows and reactions to desktop events. |
| AI companion | Text and voice conversations, custom personalities, simulated emotions and the ability to start conversations on its own. |
| Memory | Short-term context and long-term memory that the user can manage. |
| Desktop awareness | Screen captures, active window and application awareness, and relevant system events. |
| Agent tools | Optional file interaction, application/window management, mouse and keyboard control, reminders, notifications and delegated tasks. |
| Model support | Hosted APIs, local models, self-hosted backends, custom remote endpoints... idgaf just do it your own comfortable way! |
| Customization | Character packages, personality and behavior editors, shareable configurations, plugins and a developer API/SDK. |
| User control | Local-only mode, tool permissions, sensitive action confirmations, action logs, suspension and configurable token limits. |

These are plans, not a list of currently supported features. Our first priority is getting the basic companion to work properly before adding everything else, Rome wasn't built in a day.

## Roadmap

This is our current proposed order of development. Some things may be worked on in parallel, and the order may change as we test different approaches. There are no fixed release dates for now.

### Phase 1 — Core & First Prototype

- [ ] Research and test agent frameworks and rendering approaches.
- [ ] Establish the core architecture and communication between the agent and the desktop client.
- [ ] Implement basic configuration and a provider-independent LLM interface.
- [ ] Create the first 2D character with basic movement, animations and expressions.
- [ ] Implement text conversations and simple personality settings.
- [ ] Measure idle resource usage and avoid unnecessary API calls.

### Phase 2 — Desktop Companion

- [ ] Implement voice input and output.
- [ ] Add autonomous movement, window interactions and mouse/touch feedback.
- [ ] React to events such as the user returning to the computer or switching applications.
- [ ] Add basic autonomous behaviors and proactive conversations.
- [ ] Implement short-term and long-term memory with user controls.
- [ ] Add simulated emotional states and connect them to character expressions.
- [ ] Implement screen awareness, local preprocessing and configurable capture/sharing settings.
- [ ] Add suspension and configurable token budgets.

### Phase 3 — Agent Tools & Model Support

- [ ] Expand compatibility with hosted APIs, local models and custom/self-hosted endpoints.
- [ ] Work toward a fully local setup for compatible components.
- [ ] Add reminders, notifications and support for delegated tasks.
- [ ] Implement optional tools for files, applications, windows, mouse and keyboard.
- [ ] Add per-tool permissions, confirmations for sensitive actions and action history before exposing sensitive tools to users.
- [ ] Review performance and security across the supported configurations.

### Phase 4 — Customization & Community

- [ ] Define a standard format for shareable character packages and implement a safe importer.
- [ ] Expand character rendering to support 3D models.
- [ ] Implement personality and behavior editors.
- [ ] Allow users to import and export character and behavior configurations.
- [ ] Add a plugin system and external service integrations.
- [ ] Document the developer API/SDK and character creation process.

### Public Releases

- [ ] Prepare an initial usable build with installation and configuration instructions.
- [ ] Finalize the applicable code, asset and branding licenses before public distribution.
- [ ] Document supported platforms, system requirements and known limitations.
- [ ] Gather feedback and work on fixes, usability and further optimizations.

We don't intend to hold back an initial public build until every item on this roadmap is finished, the first release scope will be defined once the core is stable, optimized and secure enough to use.

---

## Privacy & AI Providers

Our intention is for Aidere to be able to see what's happening on your desktop and react accordingly. Screen awareness is planned as a default feature, with the ability to disable it and configure what can be captured or shared. We'll work on ways to process screen information locally and avoid sending full screenshots to third-party APIs whenever possible.

Things like controlling your mouse and keyboard, opening or managing applications and interacting with files are a different matter, those features should be optional and only available according to your permissions. Sensitive actions should require confirmation.

We don't plan to limit Aidere to a particular provider, alongside services such as OpenAI and Anthropic, we want users to be able to connect their own local models or services hosted on another machine or VM. A fully local setup is one of our goals, although its resource usage will depend on the models and components you choose.

Aidere itself is intended to be free. If you choose a paid API or host your own models on a paid service, those costs and the provider's data handling policies are separate from Aidere.

## Installation

TBA. We're still experimenting with things that will be used in the project, with Python as our main language. Installation instructions and system requirements will be added once there's a usable build, you could try to clone and build it yourself though, so do to your heart's contents.

---

## About the Team

We're three weirdos working together to make something we'd actually enjoy using ourselves.

- [**R4in (Andrey)**](https://github.com/AndreyFernandes-NP) — Lead Backend & AI Developer. Core architecture, agent systems, communication and APIs.
- [**Peixoto (Pedro)**](https://github.com/88pedr) — Backend & Agent Developer. Backend, APIs, research, agent tools, character movement and desktop interactions.
- [**Ervilha**](https://www.instagram.com/ervilha.arts_) — Lead Artist. Character assets, interface artwork and other visual resources.

## Contributing

Suggestions, bug reports, optimizations and contributions are welcome. We're interested in making Aidere better with the help of the community, but please keep a few things in mind when opening a PR:

- Make sure your changes have a clear purpose and are useful to the project.
- Keep your code readable, optimized where it matters and easy for other developers to maintain.
- Keep PRs reasonably scoped. Small fixes are welcome, but if you're planning a major rewrite or feature, please discuss it with us first.
- Consider how your changes affect performance, privacy and security, and explain how you tested them when applicable.
- AI-assisted code is fine as long as you actually understand what you're submitting and can explain how it works. The same standards apply whether you wrote the code yourself or used AI to help you.

We don't expect every contribution to be perfect, and we're happy to discuss improvements. However, we may ask for changes or decline a PR if it doesn't fit the project or introduces unnecessary complexity or security risks.

---

## License & Disclaimer

- Aidere is intended to be a free, non-commercial project with publicly available source code.
- We intend to allow personal modifications and community forks, as long as they remain non-commercial. Selling Aidere, its forks, or unauthorized copies or derivatives of our code and official assets is not part of the permissions we plan to grant.
- The Aidere name, official logo and branding are intended to remain reserved to the project. Unofficial forks should identify themselves as such and must not pretend to be maintained or endorsed by us.
- This README is only a high-level overview. The rights and terms for using, modifying and redistributing this project are defined by its licenses, not by this document; the code is covered by the `LICENSE` file in the repository root, and the artwork by the `LICENSE` file inside the `assets/` folder. In case of any difference, the license files prevail.
- Aidere is an independent fan project and is not affiliated with or endorsed by the creators or rights holders of *Mushoku Tensei* or any other referenced franchise.
- Third-party characters, artwork, models, voices and other materials belong to their respective rights holders and are subject to their own terms. Community packages must only contain materials that their creators are authorized to distribute.
- If there's an issue regarding an asset, attribution or unauthorized use of third-party content, please contact us so we can review it.

AI responses can be inaccurate, and automated actions may have unintended consequences. Please review your agent's permissions and any sensitive action before allowing it to proceed.

---

<p align="center"><b>From weebs, for weebs</b></p>
