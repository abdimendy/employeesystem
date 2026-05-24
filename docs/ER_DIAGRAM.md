# ER Diagram

```mermaid
erDiagram
    admin ||--o{ activity_log : performs
    departments ||--o{ employees : contains
    employees {
        int id PK
        string fullname
        string email UK
        string phone
        string gender
        int department_id FK
        string position
        decimal salary
        text address
        date date_joined
    }
    departments {
        int id PK
        string name UK
        string description
    }
    admin {
        int id PK
        string username UK
        string password
        string fullname
    }
    activity_log {
        int id PK
        string admin_username
        string action_type
        text description
        timestamp created_at
    }
```
