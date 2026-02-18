# packages/adapters/

Shared, BC-overarching adapter libraries for external systems and technical services.

## Purpose

This directory contains **reusable technical adapters** that can be consumed by any Bounded Context or service. They wrap external APIs, third-party SDKs or cross-cutting technical concerns into clean interfaces.

## Distinction from BC-internal adapters

| | `packages/adapters/` | `<bc>/src/adapter/` |
|---|---|---|
| **Scope** | Global, shared across BCs | Internal to a single BC |
| **Knows about** | External APIs & SDKs | Domain Ports of its own BC |
| **Purpose** | Reusable client libraries | Implements hexagonal ports |
| **Example** | SendGrid email client | `UserRepository` for PostgreSQL |

## How they relate

A BC-internal adapter may **use** a shared adapter library:

```
packages/adapters/email/sendgrid/     ← Generic SendGrid client (shared library)
        ^
        | uses
        |
iam/src/adapter/messaging/rabbitmq/   ← BC-specific: "On UserRegistered,
                                         send welcome email via SendGrid"
```

## Current adapters

- **email/** — Email provider integrations (SendGrid, Mailgun)
- **auth/** — Technical authentication service (login, token management, password reset). Maintains its own credentials store, consuming IAM domain events.
- **analytics/** — Analytics provider integrations
