# Juice Shop Security Tests

A hands-on web security testing project using [OWASP Juice Shop](https://owasp.org/www-project-juice-shop/),
a deliberately vulnerable web application. This repo documents security
vulnerabilities I found and verified, with written findings and automated
tests built in C# with Reqnroll and Playwright.

## Purpose
To build practical security testing skills on top of years as a QA
engineer, and to demonstrate both manual vulnerability analysis and
test automation.

## Setup
Juice Shop runs locally in Docker. It is intentionally vulnerable, so it
is bound to localhost only and never exposed to a network.

```
docker run --rm -p 127.0.0.1:3000:3000 bkimminich/juice-shop
```

Then open http://localhost:3000

## Findings

| # | Finding | Severity | OWASP Category | Report |
|---|---------|----------|----------------|--------|
| 01 | SQL injection in login (auth bypass) | Critical (9.8) | A03: Injection | [Report](findings/01-login-admin-sqli.md) |
| 02 | View another user's basket | TBD | A01: Broken Access Control | _in progress_ |

## Automated Tests
Tests are written in C# / Reqnroll / Playwright and assert the *secure*
behaviour (e.g. a user cannot access another user's basket). Against Juice
Shop these tests fail by design, demonstrating the vulnerability. See the
`JuiceShopSecurityTests` project.

**Automated test:** _in progress — see Features/LoginSqlInjection.feature_

## Disclaimer
All testing was performed against a local instance of OWASP Juice Shop,
which is designed for exactly this purpose. No real systems were tested.