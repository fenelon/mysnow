# CLAUDE.md

This file provides guidance for Claude Code when working in this repository.

## Development Commands

**Start dev server:** `bin/dev` (runs Rails server + Tailwind watcher via Foreman)

**Tests:** `bin/rails test` (unit/integration), `bin/rails test:system` (Capybara/Selenium)

**Lint:** `bin/rubocop`

**Security scans:** `bin/brakeman --no-pager`, `bin/bundler-audit`, `bin/importmap audit`

**CI (all checks):** `bin/ci`

**Database:** SQLite3. `bin/rails db:prepare` to set up. `bin/rails db:seed` imports resorts from `db/data/resorts.csv`.

**Background jobs:** `bin/jobs` (Solid Queue CLI). In production, jobs run in-process via `SOLID_QUEUE_IN_PUMA=true`.

**Deploy:** `bin/kamal deploy` (Docker to AWS ECR → gs-staging server, domain: mysnow.info)

## Architecture

Rails 8.1 + Ruby 3.4.4 app for ski resort weather monitoring. Users browse resorts, subscribe to favorites, and receive daily powder alert emails.

### Authentication

Passwordless magic link flow — no passwords used. `User.generates_token_for(:magic_link)` creates 15-minute tokens. Flow: `MagicLinksController` (request link) → `AuthMailer` (send email) → `MagicSessionsController` (validate token, create session). Rate limited to 5 requests per 3 minutes. The `Authentication` concern in `ApplicationController` handles session management; controllers opt out with `allow_unauthenticated_access`.

### Service Layer

- **WeatherService** — Fetches 7-day forecasts from Open-Meteo API (free, no auth key). Self-rate-limits with 0.5s sleep between requests.
- **AvalancheRiskCalculator** — Scores snowfall (0-6) + wind (0-3) + temp swing (0-2) = 0-11, mapped to low/moderate/high/extreme.
- **AlertConditionChecker** — Determines if a resort has a powder alert (20cm+ snowfall in 3 days).

### Background Jobs (Solid Queue)

Recurring schedules defined in `config/recurring.yml`:
- **WeatherUpdateJob** — Every 4 hours, fetches weather for all resorts.
- **DailyAlertJob** — Daily at 7am, sends powder alert emails to subscribers.

### Data Model

- **Resort** — Ski resort catalog (name, country, coordinates, slopes, lifts, elevation, etc.)
- **User** → has many **Subscriptions** → belongs to **Resort** (unique per user+resort)
- **Resort** → has many **WeatherSnapshots** (temperature, wind, snow depth, snowfall, avalanche risk, hourly/daily JSON data). `latest` scope returns most recent; `fresh` scope filters to within 6 hours.
- **Session** — Tracks user sessions with IP and user agent.

### Frontend

Hotwire (Turbo + Stimulus) with Tailwind CSS 4. Asset pipeline: Propshaft + ImportMap (no Node.js/npm). Stimulus controllers: `search_controller` (debounced form submit) and `flash_controller` (auto-dismiss after 5s). Subscriptions use Turbo Stream responses.

### Deployment

Kamal deploys a Docker image (Ruby 3.4.4-slim, jemalloc, Thruster HTTP proxy on port 80) to AWS ECR. Production uses SQLite with a persistent volume at `/rails/storage`. SSL via Let's Encrypt through kamal-proxy. Email delivery via Resend SMTP.
