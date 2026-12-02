# Rubyのバージョン
FROM ruby:3.3.14-slim

# 作業ディレクトリ
WORKDIR /rails

# RailsとMySQLに必要なパッケージ
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
    build-essential \
    default-libmysqlclient-dev \
    default-mysql-client \
    git \
    libyaml-dev \
    pkg-config \
    curl \
    libvips \
    && rm -rf /var/lib/apt/lists/*

# Bundlerの設定
ENV BUNDLE_PATH="/usr/local/bundle"

# Gemfileをコピー
COPY Gemfile Gemfile.lock ./

# Gemをインストール
RUN bundle install

# アプリケーションのファイルをコピー
COPY . .

# Railsサーバーのポート
EXPOSE 3000

# Railsを開発環境で起動
CMD ["./bin/rails", "server", "-b", "0.0.0.0"]