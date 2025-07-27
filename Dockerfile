# syntax=docker/dockerfile:1

# Set Ruby version from .ruby-version
ARG RUBY_VERSION=3.2.8
FROM ruby:$RUBY_VERSION-slim AS base

# Set working directory
WORKDIR /rails

# Install minimal runtime dependencies
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl \
      libjemalloc2 \
      libvips \
      sqlite3 && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Set production environment variables
ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_WITHOUT=development:test

# -----------------------
# BUILD STAGE
# -----------------------
FROM base AS build

# Install packages needed to build native gems (like pg)
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential \
      git \
      libpq-dev \
      libyaml-dev \
      pkg-config \
      libgmp-dev \
      libffi-dev \
      zlib1g-dev \
      libssl-dev \
      libreadline-dev && \
    rm -rf /var/lib/apt/lists /var/cache/apt/archives

# Install application gems
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy full app source code
COPY . .

# Make sure Bootsnap cache folder exists (optional)
RUN mkdir -p tmp/cache/bootsnap

# Ensure bin scripts are executable and compatible
RUN chmod +x bin/* && \
    sed -i "s/\r$//g" bin/* && \
    sed -i 's/ruby\.exe$/ruby/' bin/*

# Precompile Rails assets (skip secret check with dummy key)
RUN SECRET_KEY_BASE_DUMMY=1 ./bin/rails assets:precompile

# -----------------------
# FINAL STAGE
# -----------------------
FROM base

# Copy built gems and compiled app from build stage
COPY --from=build $BUNDLE_PATH $BUNDLE_PATH
COPY --from=build /rails /rails

# Create non-root user for security
RUN groupadd --system --gid 1000 rails && \
    useradd rails --uid 1000 --gid 1000 --create-home --shell /bin/bash && \
    chown -R rails:rails db log storage tmp
USER 1000:1000

# Set default entrypoint script (provided by Rails)
ENTRYPOINT ["/rails/bin/docker-entrypoint"]

# Expose app port
EXPOSE 80

# Default command to run Rails server (can override in Render)
CMD ["./bin/rails", "server", "-b", "0.0.0.0"]
