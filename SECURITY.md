# Security Policy

## Supported Versions

Security reports are accepted for the latest version on the `main` branch. Other versions may not receive security fixes; please upgrade to the latest version before reporting an issue when practical.

| Version        | Supported    |
| -------------- | ------------ |
| Latest `main`  | Yes          |
| Older versions | No guarantee |

## Reporting a Vulnerability

Please report suspected vulnerabilities privately using GitHub's **Report a vulnerability** feature on this repository's **Security** tab. Do not open a public issue or pull request for an unpatched vulnerability.

Include the affected version or commit, relevant configuration and environment, a clear description of the impact, and reproduction steps or a proof of concept that uses only systems you own or are explicitly authorized to test. Remove credentials, tokens, private keys, host details, and other sensitive information from reports and logs. Do not include live targets or data from third parties.

The maintainer will review the report and may follow up through GitHub. Please allow time for investigation and coordinated disclosure; no fixed response or resolution time is guaranteed.

## Safe and Authorized Use

RAVEN-C2 is an adversary-emulation framework. Use it only in isolated labs or engagements with explicit authorization and a clearly defined scope. Protect controller and agent credentials, tokens, and collected test data; restrict access to the control server; and securely remove test infrastructure when an exercise is complete. Do not deploy agents to systems outside the authorized scope.

When testing RAVEN itself, avoid committing certificates, private keys, database files, captured data, logs, or operator credentials. The repository ignores common key and certificate formats, but third-party test artifacts should still be reviewed before submission.
