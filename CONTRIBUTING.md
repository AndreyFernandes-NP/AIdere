# Contributing to AIdere

*From weebs for weebs (and yes, that includes the ones who don't write any code)*

[README](README.md) · [Roadmap](README.md#roadmap) · [Security](SECURITY.md) · [Open an issue](https://github.com/AndreyFernandes-NP/AIdere/issues/new/choose)

First of all, thanks for taking an interest in AIdere! We're a small team making a desktop companion we'd actually want to keep running on our own PCs. If you have an idea, found something broken or just want to improve what we already have, you're more than welcome to help.

You don't need to be an experienced developer to contribute at all, but you do need to care about what you're submitting. Someone else will eventually have to read, debug and maintain it (possible you or me, take that in mind if you don't want me to suffer), we aren't asking for like a perfectly engineered code, but just something meaningful and that some thought has been put on for its maintability.

## Where to start

Read the [README](README.md) and take a look at the [roadmap](README.md#roadmap) before diving into the code. We're still figuring out parts of the architecture, so don't assume that everything on the roadmap already exists.

- **Found a bug?** Open a [bug report](https://github.com/AndreyFernandes-NP/AIdere/issues/new?template=bug_report.yml) with enough information for us to reproduce it.
- **Have an idea?** Open a [feature request](https://github.com/AndreyFernandes-NP/AIdere/issues/new?template=feature_request.yml). You don't need to have a complete implementation in mind.
- **Want to fix or improve something?** A focused PR is fine for straightforward changes. For larger features, rewrites, new dependencies or changes to shared interfaces, please discuss the idea in an issue first.
- **Found a vulnerability or a way to bypass permissions?** Read [SECURITY.md](SECURITY.md). Don't open a public issue or PR containing the details.
- **Not a programmer?** Documentation, translations, usability feedback, testing and original artwork are welcome too. Discuss substantial visual changes with us before spending hours on them.

Search existing issues and PRs first. If someone is already working on the same thing, talk to them instead of starting a competition on who implements it first or better.

## What belongs in AIdere?

We're just making a silly companion, not trying to develop a new open-llm-vtuber. New features should have some practical or creative value for the companion, its users or the people creating things for it.

The basic experience should always remain simple. More type of specific or elaborate configurations are welcome, but users who just want a little character on their screen shouldn't have to learn how to configure an entire agent pipeline to get there.

We also want to keep AIdere lightweight, provider-independent and respectful of privacy. If an optional feature needs a large dependency, extra permissions, constant polling or expensive model calls, explain why and how users can avoid those costs when the feature isn't in use.

Not every good idea needs to live in the core. Once extension interfaces are available, some ideas may be better suited to a plugin, a character package or a separate community project, so if your idea has more of a plugin-like nature keep it in mind for when it's time to support plugins, or, help us add the support itself.

## Setting up and working on a change

AIdere is still in early development. Python is our primary language, but we haven't settled on every dependency, tool or supported environment yet. Follow the setup instructions and configuration files that actually exist in the repository, don't assume a particular Python version, package manager or test runner is required until we document it.

The usual Git workflow is enough to get started:

1. Fork the repository and clone your fork.
2. Add the original repository as an `upstream` remote and update your local `main` before starting work.
3. Create a branch for your change (e.g. `fix/idle-animation` or `feature/local-provider`).
4. Implement and test the change using our setup instructions.
5. Review your diff, remove unrelated files and commit with a descriptive message.
6. Push your branch and open a PR against the original repository's `experimental` branch. Any PR directed to the `main` branch is going to be denied, unless stated or discussed before. Draft PRs are fine for work that needs early feedback too.

```bash
git clone https://github.com/YOUR_USERNAME/AIdere.git
cd AIdere
git remote add upstream https://github.com/AndreyFernandes-NP/AIdere.git
git fetch upstream
git switch -c fix/your-change upstream/experimental
# Make and review your changes before committing.
git add path/to/changed_file
git commit -m "Fix a specific behavior"
git push -u origin fix/your-change
```

Replace the example username, branch and file path with your own. Don't commit virtual environments, generated caches, local settings, API keys, personal logs or unrelated build output. If you accidentally expose a credential, revoke or rotate it immediately, deleting a commit alone is not enough, don't be that dumb for your own sake.

## Code we can actually maintain

We're not asking everyone to write code exactly the way we do. We do ask that new code be consistent with the existing project and that another developer can follow it without reverse engineering the whole thing.

- Follow the conventions already used by the module. For Python, prefer readable PEP 8-style code and meaningful names, use type hints where they clarify interfaces and data structures.
- Keep responsibilities reasonably separate. Rendering, agent decisions, providers and desktop actions shouldn't become one giant function just because it works for the first prototype.
- Reuse existing interfaces when they fit. Avoid both duplicated logic and abstractions that only exist in anticipation of imaginary future features.
- Handle expected failures, timeouts and cancellation properly. Don't swallow errors or silently continue when a permission check fails.
- Avoid hardcoded paths, credentials, model names and provider-specific assumptions in shared components. Defaults and provider-specific behavior belong in the appropriate configuration or adapter.
- Explain non-obvious decisions in comments or docstrings. Use English for code identifiers, shared documentation and comments so more people can work on the same codebase.
- Keep formatting-only changes separate from functional changes when practical, use whichever formatter, linter and checks are configured in the repository, don't introduce for god's sake a second tool just for your PR in any excuse.

A few more lines of understandable code are preferable to a clever one-liner nobody wants to touch. The reverse is also true, please don't introduce an entire framework to solve a problem we could handle cleanly in a small function.

### Performance matters (especially when nothing is happening)

AIdere is supposed to sit in the background while people play games, work, fap or do whatever else on their PCs. A feature working correctly during the first call or for their first thirty seconds is not the same as it working well throughout the ENTIRE day.

For changes that affect the runtime, consider idle CPU/GPU usage, RAM, unnecessary redraws, wakeups, network requests and token consumption. Prefer reacting to events or using bounded, cancellable scheduling when practical, also preferable avoid busy loops and blocking calls in the UI or event loop. Make sure workers, timers, streams and other resources are cleaned up when disabled or closed.

For an optimization PR, show what got better. A simple before/after measurement with the same setup, workload and sampling period is often enough. If something hasn't been measured, say so rather than calling it an optimization just because the code looks shorter or their logic is 'clever'.

### Privacy and security aren't optional extras

Please read [SECURITY.md](SECURITY.md) before working on screen awareness, model providers, memory, plugins, character importers or tools that can interact with the user's computer. Some of these components are planned rather than implemented.

- Keep desktop actions behind explicit application-side permission checks. A model's response, a prompt or text found on the screen is not authorization to do something.
- Don't expand data collection, send additional context to a provider or weaken local-only behavior without documenting the change and discussing it first.
- Validate tool inputs, imported files and external responses. Treat character packages, plugins, screen content and model output as untrusted input, don't execute arbitrary content as part of importing a character.
- Avoid logging secrets, screenshots, private conversations and memory contents. Use synthetic or redacted data in examples and tests.
- Preserve user control over cancellation, sensitive-action confirmation and permissions, if authorization cannot be determined it should fail and close.

If the change reveals an existing exploitable vulnerability, stop discussing its details in public and follow the private reporting process instead.

## Tests and documentation

Test the behavior you changed, not just whether the application starts. A bug fix should ideally come with a regression test, the same way a new feature should cover its normal use and relevant failure cases. For agent-related code, mock provider responses and desktop tools where possible so tests don't spend money, disclose data or operate on someone's real desktop.

If a test suite or CI check is available, run the relevant checks and report the outcome. If we're not there yet, manual reproduction steps and actual observed results are useful too if you didn't know that. Mention anything you couldn't test, including platforms you don't have access to or some cases that you couldn't reproduce properly. Don't mark a check as passing when it hasn't even been run.

For UI or animation changes, a short recording or screenshot is helpful (just remove any personal information first bro). For provider changes, document which providers and configurations were actually tested, not just the ones that should theoretically work.

Update the relevant documentation alongside a change that affects configuration, setup, behavior, permissions, public interfaces or supported environments. Include an example when it makes the change easier to understand. If no suitable documentation exists yet, explain the behavior in the PR and suggest where it should eventually be.

Documentation-only PRs don't need runtime tests of course, but don't forget to check links, examples and instructions against the current code.

## About AI-assisted contributions

We're literally building an AI companion, so no, using AI to help you write code isn't forbidden or sinful :l

What we don't want is a PR full of generated code that the person submitting it can't even fucking explain. Review what the AI produced, understand its dependencies and side effects, and test it yourself. Be able to explain why a particular implementation was chosen and what happens when it fails.

Mention substantial AI assistance in the PR, especially when it produced implementation logic, tests or architectural changes. Routine autocomplete or proofreading doesn't need a detailed report, never EVER send private user data, credentials or unpublished security findings to an AI service without authorization.

You're responsible for what you submit, including correctness, compatibility and the rights to any code or assets. If we ask a question during review, we expect an explanation based on your own understanding, not another unverified generated answer.

## Artwork, external code and licensing

The code is covered by the [PolyForm Noncommercial License 1.0.0](LICENSE), while the artist's original artwork is covered by the separate [asset license (CC BY-NC 4.0)](assets/LICENSE), subject to its stated exclusions. The latter doesn't grant rights over characters belonging to other franchises.

Only submit material you created or have permission to contribute under the applicable terms. Identify external code, assets, fonts, voices, dependencies and their licenses, retain required notices and discuss uncertain compatibility before submission. Do not assume that something being free to download makes it free to redistribute.

By submitting material intended for inclusion, you should be willing and authorized to license your contribution under the applicable repository terms, unless a separate arrangement is explicitly agreed with the maintainers. This guide is not a copyright assignment or a replacement for the license files. Discuss unclear ownership or licensing before submitting.

## Opening a pull request

Use the [PR template](.github/pull_request_template.md). Give the change a useful title, explain the problem and the reason for your approach, link related issues, list the tests you actually ran and disclose any relevant limitations. Use `Closes #123` only if the PR resolves any issue, otherwise use `Refs #123`.

Keep the diff coherent: small fixes are welcome, but unrelated changes shouldn't be bundled together. Large changes are fine when agreed on and reviewable in stages, there's also no magic minimum number of lines, a one-line fix that solves a real problem is still a fix nonetheless.

Review your own PR before requesting a review, if a section of the template doesn't apply, write `N/A` and briefly explain when necessary. Please don't hide unfinished work, test failures or changed permissions behind a checked box, we aren't Satan or Jesus to judge you or your soul and a decline isn't the end of the world.

## Reviews and the community

We may ask for changes, suggest another approach or decline a contribution that doesn't fit the project, don't take it as something personal for the love of god, it's all about what are the changes and not 'who are you'. Likewise, disagreeing with our implementation is fine if you can explain your reasoning.

Please, if you love your parents (or girlfriend (even though we don't have that), or pet, or idk what else to say), be patient with reviews, we work on AIdere alongside a lot of other responsibilities and we would only work on it full-time if it pays our food and bills. Keep discussions constructive, respect people's boundaries and don't harass contributors, spam issues or share anyone's private information. Maintainers may close duplicate, out-of-scope, abusive or unreviewable submissions and may reopen them when the relevant problems are addressed.

Thanks for helping us make something we'd all enjoy having on our desktops. (づ｡◕‿‿◕｡)づ
