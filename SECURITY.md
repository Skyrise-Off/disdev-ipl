# Security policy

disdev-ipl is a FiveM resource with no network event from the clients: only the server writes the shared state (state bags), and it checks every value it receives through its exports and its console command. It has no database, no web request and no telemetry. The documentation site is static (Jekyll on GitHub Pages).

## Reporting a problem

Please report privately, not in a public issue, anything such as:

- a way for a player to change what other players see, or to crash the server or other clients;
- a script or a file in this repository that runs something unexpected;
- a link on the site that leads to malware, phishing or harmful content;
- personal data that should not be published.

Report it through [GitHub private vulnerability reporting](https://github.com/Skyrise-Off/disdev-ipl/security/advisories/new) or a ticket on the [DisDev Discord](https://discord.gg/DrSNm7w7tP) (#open-a-ticket). We answer within a few days and publish a fix as soon as the problem is confirmed.

A wrong interior, style or entity set is not a security issue: open a normal [issue](https://github.com/Skyrise-Off/disdev-ipl/issues/new/choose).

## Supported versions

Only the latest release and the `main` branch are maintained.
