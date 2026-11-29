# cigna-cli

**Status: placeholder. There is no code here yet.**

`cigna` will read one Cigna member's own records: coverage, claims with
their explanations of benefits, prescriptions and immunizations. It will
hand them to [medrec](https://github.com/own-your-health/medrec-cli) as
FHIR resources, like the other own-your-health provider CLIs.

It is not built yet because building it needs an active Cigna account to
observe. A member's sign-in has to be watched once, and every request
checked against real answers, before any code is written. Until someone
with an active myCigna login (or a plan covered by Cigna's Patient Access
API) can take part, this repository holds only what Cigna publishes:
[docs/api.md](docs/api.md) lists the two possible routes and what is known
about each.

Unofficial; not affiliated with or endorsed by Cigna or The Cigna Group.

## What it will need

- An active myCigna member account (a member's own login, never a
  provider's or an employer's), or
- a Cigna plan that Cigna's Patient Access API covers, and an application
  registered on Cigna's developer portal. Individual and family plans are
  covered now; Cigna's documentation says US commercial plans join on
  January 1, 2027.

## Contributing

Open an issue if you have an active Cigna account and want this built.
Do not post anything from your account: no names, member numbers, claims
or screenshots.

## License

Copyright (C) 2026 Caleb Piekstra. Licensed under the GNU Affero General
Public License, version 3 only (AGPL-3.0-only); see LICENSE.
