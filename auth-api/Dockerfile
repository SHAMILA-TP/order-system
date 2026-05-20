# ── Stage 1: Build ──────────────────────────────────────────────────────────
# Install gems separately so Docker caches this layer.
# If only app code changes, gem install is skipped on next build.
FROM ruby:3.2-slim AS build

RUN apt-get update && apt-get install -y \
  build-essential \
  libpq-dev \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

# ── Stage 2: Run ─────────────────────────────────────────────────────────────
# Separate stage keeps final image smaller — no compilers, just runtime.
FROM ruby:3.2-slim

RUN apt-get update && apt-get install -y \
  libpq-dev \
  postgresql-client \
  curl \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy installed gems from build stage
COPY --from=build /usr/local/bundle /usr/local/bundle

# Copy app code
COPY . .

EXPOSE 3000

CMD ["bundle", "exec", "rails", "server", "-b", "0.0.0.0", "-p", "3000"]
