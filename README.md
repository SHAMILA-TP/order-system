# Order System — Microservices with Rails

Two independent Rails API services demonstrating microservices architecture.

## Services

| Service | Port | Responsibility |
|---|---|---|
| auth-api | 3000 | Register, login, issue & validate JWT |
| order-api | 3001 | Create & manage orders (requires JWT) |
| sidekiq | — | Background job: sends order notification |

## Run Locally (without Docker)

**Terminal 1 — auth-api:**
```bash
cd auth-api
bundle exec rails db:create db:migrate
bundle exec rails server -p 3000
```

**Terminal 2 — order-api:**
```bash
cd order-api
bundle exec rails db:create db:migrate
bundle exec rails server -p 3001
```

## Run with Docker

```bash
docker-compose up --build
```

## API Usage

**Register:**
```bash
curl -X POST http://localhost:3000/register \
  -H "Content-Type: application/json" \
  -d '{"email":"ahmed@hotel.com","password":"secret123","password_confirmation":"secret123"}'
```

**Login:**
```bash
curl -X POST http://localhost:3000/login \
  -H "Content-Type: application/json" \
  -d '{"email":"ahmed@hotel.com","password":"secret123"}'
```

**Create Order (use token from login):**
```bash
curl -X POST http://localhost:3001/orders \
  -H "Authorization: Bearer YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"description":"Late checkout requested"}'
```

**List Orders:**
```bash
curl http://localhost:3001/orders \
  -H "Authorization: Bearer YOUR_TOKEN"
```
