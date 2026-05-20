# ── Stage 1: Build ──────────────────────────────────────────────────────────
FROM ruby:3.2-slim AS build

RUN apt-get update && apt-get install -y \
  build-essential \
  libpq-dev \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

# ── Stage 2: Run ─────────────────────────────────────────────────────────────
FROM ruby:3.2-slim

RUN apt-get update && apt-get install -y \
  libpq-dev \
  postgresql-client \
  curl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=build /usr/local/bundle /usr/local/bundle
COPY . .

EXPOSE 3001

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3001"]
