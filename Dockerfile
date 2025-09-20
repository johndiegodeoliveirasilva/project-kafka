# syntax=docker/dockerfile:1
# check=error=true

# This Dockerfile is designed for production, not development. Use with Kamal or build'n'run by hand:
# docker build -t project_kafka .
# docker run -d -p 80:80 -e RAILS_MASTER_KEY=<value from config/master.key> --name project_kafka project_kafka

# For a containerized dev environment, see Dev Containers: https://guides.rubyonrails.org/getting_started_with_devcontainer.html

# Make sure RUBY_VERSION matches the Ruby version in .ruby-version
ARG RUBY_VERSION=3.4.4
FROM docker.io/library/ruby:$RUBY_VERSION-slim AS base

# Rails app lives here
WORKDIR /rails

# Install base packages
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
        curl \
        libjemalloc2 \
        libvips \
        postgresql-client \
        libyaml-dev \
        build-essential \
        && rm -rf /var/lib/apt/lists /var/cache/apt/archives

COPY Gemfile* ./
RUN bundle install

COPY . .

EXPOSE 3000