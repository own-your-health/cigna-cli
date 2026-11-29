# How cigna will read a Cigna member's records

Nothing here has been observed signed in. Everything below comes from
Cigna's public developer documentation and from the sign-in pages as any
visitor sees them, written down in November 2026. Each item says which.

## Status

Not started. No sign-in has succeeded and no member request has been
observed. Work starts once an active member account is available.

## Route 1: the Patient Access API (preferred)

Cigna's developer portal documents a FHIR R4 Patient Access API, under
the CMS interoperability rule. Source: the portal's Patient Access
documentation, getting-started guide, sandbox guide and release notes.

| Item | What the documentation says |
|---|---|
| Who it covers | Individual and family plans governed by CMS. US commercial plans from January 1, 2027. Cigna Medicare Advantage moved to HealthSpring's own portal on November 1, 2025 |
| Standards | CARIN for Blue Button (claims, CPCDS) and US Core (clinical), FHIR R4 |
| Base URL | `https://fhir.cigna.com/PatientAccess/v1`; sandbox `https://fhir.cigna.com/PatientAccess/v1-devportal/` |
| Sign-in | OAuth 2.0 / OpenID Connect through `https://p.universal-login.cigna.com/authorize` and `/oauth/token`, as SMART App Launch describes |
| Application types | `regular_web` (with a client secret), `spa`, `native` |
| Scopes | `openid`, `profile`, `email`, `patient/*.rs`, `offline_access` (a refresh token) |
| Registration | Free, on the developer portal; registering grants sandbox access with synthetic members |
| Change ahead | Applications must be re-registered with new credentials by January 30, 2027 |

Resource types in the API's published definitions: AllergyIntolerance,
CarePlan, CareTeam, Condition, Coverage, Device, DiagnosticReport,
DocumentReference, Encounter, ExplanationOfBenefit, Goal, Immunization,
List, Location, Medication, MedicationDispense, MedicationKnowledge,
MedicationRequest, Observation, Organization, Patient, Practitioner,
PractitionerRole, Procedure, Provenance.

A `native` application with a loopback redirect and PKCE fits a command
line. It works only for a member whose plan the API covers.

## Route 2: the myCigna member site

For a plan the API does not cover yet, the member site is the other
route. Seen from outside, without signing in:

- my.cigna.com signs members in through Cigna's universal login
  (`/u/login/identifier`), with an IBM OAuth server
  (`/mga/sps/oauth/oauth20/authorize`, `/token`, `/introspect`,
  `/revoke`) behind it.
- The site's terms of use govern automated access. Using it is the
  account owner's decision.

What the signed-in site requests, and whether its own JSON is enough to
build claims and explanations of benefits, is unknown until a member
signs in.

## Before building

1. Confirm on the sign-in page that the account is a member's, not a
   provider's or an employer's.
2. Sign in once, by hand, and record the requests by shape only.
3. Write those requests here, then build on cli-common and
   medical-common like the other provider CLIs.
