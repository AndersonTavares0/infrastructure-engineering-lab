# Security policy

Before the first release, security fixes target `main`. Once releases exist, this lab will maintain `main` and the latest released minor line while it remains in use.

Use [private vulnerability reporting](https://github.com/AndersonTavares0/infrastructure-engineering-lab/security/advisories/new). Include the affected revision, impact and sanitized reproduction information. Do not open a public issue with vulnerability details or credentials. The maintainer aims to acknowledge reports within seven days.

Use isolated lab resources and synthetic data. Store deployment credentials and private inventory outside the public repository and its CI artifacts. If a secret is exposed, revoke or rotate it before handling repository history or logs.
