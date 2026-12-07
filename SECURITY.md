# Security Policy

[README](README.md) · [Contributing](CONTRIBUTING.md) · [Private vulnerability reporting](https://github.com/AndreyFernandes-NP/AIdere/security/advisories/new)

AIdere is intended to run alongside a user's everyday applications and is able to observe screen content, remember conversations and perform desktop actions. This makes privacy and security particularly important to us, even while the project is still in development.

We welcome good-faith security reports, don't worry about having a fix ready to tell us that something is wrong, just go and help us!

## Supported versions

| Version / branch | Security maintenance |
| --- | --- |
| Current `main` branch (pre-release) | Reviewed on a best-effort basis |
| `Experimental` branch | Continuosly reviewed and worked on regularly |
| Older commits and other experimental branches | No dedicated backports or maintenance commitment |
| Third-party forks and modified builds | Maintained by their respective authors |

There is currently no announced public release or stable version support policy, this section will be updated when we begin publishing supported releases. Please report vulnerabilities that affect the current upstream code even if you first encountered them in a fork that have been merged or an older commit as they could still be there.

## Reporting a vulnerability

> [!IMPORTANT]
> Do not disclose exploitable vulnerabilities, exposed credentials, private data or permission bypasses in public Issues, Pull Requests or comments.

Use GitHub's [private vulnerability reporting form](https://github.com/AndreyFernandes-NP/AIdere/security/advisories/new) to contact us. If the form is unavailable, you can contact us separately on discord or just open a PR or Issue where we can give our contacts or ask for a private channel without including any vulnerability details on it. Please, do not use an ordinary bug report to disclose the finding.

A helpful private report includes:

- A short summary of the vulnerability and the affected functionality.
- The affected version or commit, operating system and relevant configuration, with secrets removed.
- Safe, minimal reproduction steps and any prerequisites. Use a test account, synthetic data or an isolated environment when practical.
- What is broken, the expected behavior and what an unauthorized party could gain or do with it.
- Sanitized logs, code references or a minimal proof of concept, if available.
- Suggested mitigation or a possible fix (optional), and any disclosure constraints you would like us to consider.

Please do not include real user conversations, screenshots, API keys, authentication tokens or other personal information. If a secret has been exposed, revoke or rotate it rather than relying on the report to remove it. If sensitive evidence is genuinely necessary, coordinate its safe handling privately first before sending it to us.

## What to report privately

The following areas are particularly relevant to our planned architecture, it doesn't mean they're functional already, but it's just a way to give off examples.

| Area | Examples of security concerns |
| --- | --- |
| Agent tools and permissions | Unauthorized file access, command execution, desktop actions, or bypasses of sensitive-action confirmation. |
| Screen awareness and privacy | Captures made outside the user's settings, unexpected data transmission or leakage of screen content. |
| Memory and credentials | Exposure of conversation history, private memory, configuration secrets or provider credentials. |
| Model and external inputs | Prompt injection that crosses any type of authorization, unsafe tool invocation or unintended disclosure. |
| Character packages and plugins | Unsafe extraction, unauthorized code execution, path traversal or other flaws in handling untrusted packages. |
| Local or remote integrations | Unauthorized access to exposed services, insecure handling of authentication or unexpected network access. |
| Dependencies and distribution | Affected dependencies, compromised build or update processes, or other reproducible supply-chain vulnerabilities. |

A model giving an inaccurate answer, an animation bug or an ordinary performance issue is not necessarily a security vulnerability. Use the [issue templates](https://github.com/AndreyFernandes-NP/AIdere/issues/new/choose) for ordinary bugs and suggestions, unless the behavior exposes private data, bypasses a permission or otherwise has a credible security impact. When in doubt, report privately.

Dependency scanner alerts or AI-generated findings are welcome when they identify a credible impact on AIdere. Please verify applicability and provide context, a generic list of possible weaknesses without evidence is difficult for us to act on.

## Responsible research and disclosure

We ask researchers to test only systems, accounts and data they own or have explicit permission to test, use the smallest demonstration necessary to establish the issue in your case. Avoid disrupting services, accessing other people's information, destructive operations, persistence or further access after demonstrating the vulnerability. If you accidentally encounter traces of private data, stop, avoid copying or retaining it and notify us privately.

Please coordinate with us so we have a reasonable opportunity to investigate and address the problem, we understand that researchers may have disclosure policies of their own, tell us about those in the private report so we can work out a reasonable approach.

## What happens after reporting?

We aim to acknowledge credible reports, assess the affected scope and severity, and work on a mitigation or fix where appropriate, if we find there's a need we will request clarification or additional reproduction details. We aim to communicate relevant progress through the private reporting channel and, when appropriate, publish a security advisory and credit the reporter if they wish to be credited.

As a small volunteer team, we cannot promise a fixed response or patch deadline asap. There is no paid bug bounty program currently, please follow up privately if a report has not received a response yet.

## Security principles for contributors

AIdere's intended security design is based on user control and minimal necessary access, changes should preserve explicit permissions, sensitive-action confirmations, local-only settings, secure handling of credentials and untrusted inputs, and meaningful cancellation and visibility of agent actions. The model itself should not be the only enforcement mechanism for a security decision.

See [CONTRIBUTING.md](CONTRIBUTING.md#privacy-and-security-arent-optional-extras) for development expectations. These are design requirements and goals, not guarantees that the pre-release code or any first version code already implements every type of protection known to mankind. Do not run experimental builds with sensitive data or broad system permissions until the relevant safeguards have been implemented and tested.

Thank you for helping us keep AIdere a companion people can trust on their desktops.
