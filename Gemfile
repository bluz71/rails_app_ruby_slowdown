source "https://rubygems.org"

gem "rails", "~> 8.1"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"
# gem "bcrypt", "~> 3.1.7"

gem "bootsnap", require: false
gem "kamal", require: false
gem "thruster", require: false

group :development, :test do
  gem "bundler-audit", require: false # bundle exec bundler-audit
  gem "brakeman", require: false  # bundle exec brakeman
end

group :development do
  gem "web-console"
end

group :test do
  gem "capybara"
end

gem "dry-initializer", "~> 3.2"
gem "shrine", "~> 3.6"
gem "image_processing", "~> 1.14"

group :development, :test do
  gem "readline"
  gem "benchmark"
end
