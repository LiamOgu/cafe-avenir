ARG RUBY_VERSION=3.2.3

FROM ruby:${RUBY_VERSION}-slim AS builder

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      build-essential \
      git \
      libmariadb-dev-compat \
      libmariadb-dev \
      pkg-config \
      tzdata \
      curl \
      nodejs \
      default-mysql-client \
      libvips-dev && \
    rm -rf /var/lib/apt/lists/*

ENV BUNDLE_WITHOUT="development:test" \
    BUNDLE_PATH="/usr/local/bundle" \
    BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .

ENV RAILS_ENV=production \
    NODE_ENV=production

# Précompile les assets (Propshaft) et prépare les fichiers digestés
RUN bundle exec rake assets:precompile

FROM ruby:${RUBY_VERSION}-slim AS app

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update -qq && \
    apt-get install -y --no-install-recommends \
      libmariadb3 \
      tzdata \
      default-mysql-client \
      libvips42 && \
    rm -rf /var/lib/apt/lists/*

ENV BUNDLE_WITHOUT="development:test" \
    BUNDLE_PATH="/usr/local/bundle" \
    RAILS_ENV=production \
    NODE_ENV=production \
    RAILS_SERVE_STATIC_FILES=1 \
    RAILS_LOG_TO_STDOUT=1 \
    PORT=3000

WORKDIR /app

# Utilisateur non-root
RUN addgroup --system app && adduser --system --ingroup app app

COPY --from=builder /usr/local/bundle /usr/local/bundle
COPY --from=builder /app /app

EXPOSE 3000
USER app

CMD ["bundle", "exec", "puma", "-C", "config/puma.rb"]
