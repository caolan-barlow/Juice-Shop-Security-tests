# Finding 01: SQL Injection in Login (Authentication Bypass)

**Severity:** Critical
**OWASP Top 10:** A03:2021 – Injection
**Affected endpoint:** POST /rest/user/login

## Summary
The login form passes user input directly into a SQL query without
sanitisation. An attacker can bypass authentication and log in as any
user, including the administrator, without knowing a password.

## Why It Happens
The application builds its login query by inserting the email straight
into the SQL string, roughly:

    SELECT * FROM Users WHERE email = '<input>' AND password = '...'

Because the input isn't treated as data, a crafted email can change the
meaning of the query itself.

## Steps to Reproduce
1. Go to Account > Login.
2. **Probe:** enter a single quote ' in the email field, any password,
   and log in. The server returns HTTP 500 (Internal Server Error),
   confirming the input reaches the database unescaped.
3. **Exploit:** enter ' OR 1=1-- in the email field, any password,
   and log in.

## Expected Result
The login is rejected with an "invalid email or password" message.

## Actual Result
The user is logged in as the administrator (admin@juice-sh.op).
The " OR 1=1-- " condition is always true, returning all users; the app
logs in the first (admin), and -- comments out the password check.

## Impact
Full authentication bypass. An attacker gains admin access to all
accounts and data with no valid credentials.

## Severity Rationale
Critical (CVSS 3.1: 9.8). Network-accessible, low attack complexity,
requires no privileges or user interaction, with complete loss of
confidentiality, integrity and availability.

CVSS vector: AV:N/AC:L/PR:N/UI:N/S:U/C:H/I:H/A:H

Score calculated using the FIRST.org CVSS v3.1 calculator:
https://www.first.org/cvss/calculator/3-1

## Recommended Fix
Use parameterised queries / prepared statements so input is always
treated as data, never as part of the SQL command. Never concatenate
user input into a query string.

## Evidence

**Probe — a single quote causes a 500 error, showing input reaches the database:**
![Single quote causes 500 error](images/01-1-probe-500.png)

**Exploit — the injection payload in the email field:**
![SQL injection payload in login form](images/01-2-payload.png)

**Result — logged in as administrator without a valid password:**
![Logged in as admin](images/01-3-admin-access.png)