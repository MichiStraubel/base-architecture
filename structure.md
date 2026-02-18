myapp-monorepo/
│
├── docker-compose.yml                          ← Orchestrierung aller Services
├── docker-compose.override.yml                 ← Dev-Overrides (Volumes, Hot-Reload)
├── .env.example                                ← Umgebungsvariablen-Vorlage
├── .gitignore
│
├── apps/
│   ├── customer-portal/
│   ├── customer-bff/
│   ├── admin-portal/
│   └── admin-bff/
│
├── packages/
│   ├── business/
│   │   ├── _shared/
│   │   │   ├── value-objects/
│   │   │   ├── exceptions/
│   │   │   └── interfaces/
│   │   │
│   │   ├── iam/
│   │   │   ├── Dockerfile
│   │   │   ├── Dockerfile.dev
│   │   │   ├── public/                         ← Einstiegspunkt (Front-Controller, Bootstrap)
│   │   │   ├── specs/
│   │   │   │   └── openapi.yaml
│   │   │   └── src/
│   │   │       ├── domain/
│   │   │       │   ├── aggregates/
│   │   │       │   ├── entities/
│   │   │       │   ├── value-objects/
│   │   │       │   ├── events/
│   │   │       │   ├── services/
│   │   │       │   ├── repositories/           ← Interfaces (Ports)
│   │   │       │   ├── factories/
│   │   │       │   └── specifications/
│   │   │       │
│   │   │       ├── application/
│   │   │       │   ├── commands/               ← Command-Side only (CQRS)
│   │   │       │   │   ├── RegisterUser/
│   │   │       │   │   ├── ActivateUser/
│   │   │       │   │   ├── DeactivateUser/
│   │   │       │   │   ├── ChangePassword/
│   │   │       │   │   └── AssignRole/
│   │   │       │   ├── dto/
│   │   │       │   └── ports/
│   │   │       │
│   │   │       └── adapter/                     ← BC-eigene Adapter
│   │   │           ├── persistence/
│   │   │           │   ├── postgresql/
│   │   │           │   ├── mysql/
│   │   │           │   └── mariadb/
│   │   │           └── messaging/               ← Event Publishing
│   │   │               ├── rabbitmq/
│   │   │               └── kafka/
│   │   │
│   │   └── projection/                          ← Read-Side (CQRS)
│   │       ├── Dockerfile
│   │       ├── Dockerfile.dev
│   │       ├── public/                         ← Einstiegspunkt
│   │       ├── specs/
│   │       │   └── openapi.yaml               ← Read API (Users, etc.)
│   │       └── src/
│   │           ├── domain/
│   │           │   ├── read-models/            ← Projizierte Datenstrukturen
│   │           │   ├── events/                 ← Event-Handler Interfaces
│   │           │   └── repositories/           ← Interfaces (Ports)
│   │           │
│   │           ├── application/
│   │           │   ├── queries/                ← Query-Side only (CQRS)
│   │           │   │   ├── GetUserById/
│   │           │   │   ├── GetAllUsers/
│   │           │   │   └── GetUsersByRole/
│   │           │   ├── event-handlers/         ← Konsumiert Domain Events, baut Read-Models
│   │           │   ├── dto/
│   │           │   └── ports/
│   │           │
│   │           └── adapter/                     ← BC-eigene Adapter
│   │               ├── persistence/
│   │               │   ├── postgresql/
│   │               │   ├── mysql/
│   │               │   └── mariadb/
│   │               └── messaging/               ← Event Consuming
│   │                   ├── rabbitmq/
│   │                   └── kafka/
│   │
│   ├── infrastructure/                      ← NUR Shared Infrastructure
│   │   ├── database/
│   │   │   └── connection/                 ← DB Connection Pool
│   │   ├── messaging/
│   │   │   ├── kafka/                      ← Kafka Client
│   │   │   └── rabbitmq/
│   │   ├── cache/                          ← Redis Client
│   │   └── storage/                        ← S3/File Storage
│   │
│   ├── adapters/
│   │   ├── email/
│   │   │   ├── sendgrid/
│   │   │   └── mailgun/
│   │   ├── auth/                              ← Technischer Auth-Service
│   │   │   ├── Dockerfile
│   │   │   ├── Dockerfile.dev
│   │   │   ├── specs/
│   │   │   │   └── openapi.yaml              ← Login, Logout, Refresh, Password Reset
│   │   │   └── src/
│   │   │       └── adapter/
│   │   │           ├── persistence/           ← Eigener Credentials-Store
│   │   │           │   ├── postgresql/
│   │   │           │   ├── mysql/
│   │   │           │   └── mariadb/
│   │   │           └── messaging/             ← Konsumiert IAM Events (UserRegistered, PasswordChanged)
│   │   │               ├── rabbitmq/
│   │   │               └── kafka/
│   │   └── analytics/
│   │
│   ├── _shared/
│   │   ├── types/
│   │   ├── constants/
│   │   ├── utils/
│   │   └── validation/
│   │
│   └── ui/
│       ├── components/
│       ├── design-system/
│       └── hooks/
│
├── docker/
│   ├── base-images/
│   ├── configs/
│   │   └── nginx.conf                         ← Reverse Proxy Config
│   ├── scripts/
│   └── init-scripts/
│       ├── mysql-command/                     ← Schema-Init Command-DB
│       │   └── 01-init.sql
│       ├── mysql-projection/                  ← Schema-Init Projection-DB
│       │   └── 01-init.sql
│       └── mysql-auth/                        ← Schema-Init Auth-DB
│           └── 01-init.sql
│
├── config/
│   ├── eslint/
│   ├── typescript/
│   └── prettier/
│
└── .github/
    └── workflows/