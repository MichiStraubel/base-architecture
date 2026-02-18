myapp-monorepo/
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
│   │   │   ├── domain/
│   │   │   │   ├── aggregates/
│   │   │   │   ├── entities/
│   │   │   │   ├── value-objects/
│   │   │   │   ├── events/
│   │   │   │   ├── services/
│   │   │   │   ├── repositories/           ← Interfaces (Ports)
│   │   │   │   ├── factories/
│   │   │   │   └── specifications/
│   │   │   │
│   │   │   ├── application/
│   │   │   │   ├── commands/
│   │   │   │   │   ├── RegisterUser/
│   │   │   │   │   ├── ActivateUser/
│   │   │   │   │   ├── DeactivateUser/
│   │   │   │   │   ├── ChangePassword/
│   │   │   │   │   └── AssignRole/
│   │   │   │   ├── queries/
│   │   │   │   │   ├── GetUserById/
│   │   │   │   │   ├── GetAllUsers/
│   │   │   │   │   └── GetUsersByRole/
│   │   │   │   ├── dto/
│   │   │   │   └── ports/
│   │   │   │
│   │   │   └── infrastructure/              ← BC-eigene Infrastructure
│   │   │       └── persistence/
│   │   │           └── repositories/       ← Implementierungen
│   │   │
│   │   └── reporting/
│   │       ├── domain/
│   │       │   ├── aggregates/
│   │       │   ├── entities/
│   │       │   ├── value-objects/
│   │       │   ├── events/
│   │       │   ├── services/
│   │       │   ├── repositories/           ← Interfaces
│   │       │   ├── factories/
│   │       │   └── specifications/
│   │       │
│   │       ├── application/
│   │       │   ├── commands/
│   │       │   │   ├── GenerateReport/
│   │       │   │   ├── ScheduleReport/
│   │       │   │   └── ExportReport/
│   │       │   ├── queries/
│   │       │   │   ├── GetReportById/
│   │       │   │   ├── GetReportsByUser/
│   │       │   │   └── GetReportTemplates/
│   │       │   ├── dto/
│   │       │   └── ports/
│   │       │
│   │       └── infrastructure/              ← BC-eigene Infrastructure
│   │           └── persistence/
│   │               └── repositories/       ← Implementierungen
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
│   │   ├── auth/
│   │   │   └── jwt/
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
│   ├── scripts/
│   └── init-scripts/
│
├── config/
│   ├── eslint/
│   ├── typescript/
│   └── prettier/
│
└── .github/
    └── workflows/