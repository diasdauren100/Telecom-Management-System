# ER Diagram

```mermaid
erDiagram
    subscribers ||--o{ sim_cards : owns
    subscribers ||--o| subscriptions : has
    tariffs ||--o{ subscriptions : provides
    subscribers ||--o{ tariff_history : changes
    tariffs ||--o{ tariff_history : old_tariff
    tariffs ||--o{ tariff_history : new_tariff
    subscribers ||--o{ calls : makes
    subscribers ||--o{ sms_usage : sends
    subscribers ||--o{ internet_usage : uses
    subscribers ||--o{ subscriber_packages : activates
    service_packages ||--o{ subscriber_packages : includes
    subscribers ||--o{ payments : pays
    subscribers ||--o{ invoices : receives
    subscribers ||--o{ complaints : submits
    branches ||--o{ employees : employs
```
