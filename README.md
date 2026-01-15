# Rails Application highlighting Ruby 3.4 slowdown

Please install system-level `libvips`, for example:

```sh
sudo apt install libvips
```

Run as follows:

```sh
bundle config set force_ruby_platform true
bundle install
bundle exec rails db:create
RUBY_YJIT_ENABLE=0 time bundle exec rails db:reset
```
