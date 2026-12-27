# Contributing

Thanks for your interest in improving RAVEN. Contributions should support authorized security testing, controlled research, or project quality.

## Before you start

- Read the [Code of Conduct](./CODE-OF-CONDUCT.md) and [Security Policy](./SECURITY.md).
- Check existing issues and pull requests before starting substantial work.
- For a significant change, open an issue first to discuss the scope and approach.
- Work only with systems you own or have explicit written authorization to test. Do not include live third-party targets, credentials, private keys, captured data, or other sensitive material in an issue or patch.

## Make a change

1. Fork the repository and create a focused branch from `main`.
2. Keep changes narrowly scoped and follow the existing project conventions.
3. Add or update tests when behavior changes.
4. Run the relevant checks available for the files you changed, and describe any checks you could not run.
5. Review your diff for secrets, generated artifacts, unrelated changes, and unsafe or unauthorized test data.

## Submit a pull request

Describe the motivation, summarize the changes, and include the checks performed. Link related issues where applicable. For behavioral changes, explain the expected impact and any compatibility considerations. Do not include exploit payloads or instructions intended to target systems without authorization.

Pull requests may be revised, declined, or delayed while maintainers review them. Please keep follow-up discussion respectful and focused.

## Reporting security issues

Do not report an unpatched vulnerability in a public issue or pull request. Follow the private reporting instructions in [SECURITY.md](./SECURITY.md).
