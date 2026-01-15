require "shrine"
require "shrine/storage/file_system"
require "shrine/storage/memory"

if Rails.env.production?
  require "shrine/storage/s3"
  s3_options = {
    bucket: Rails.application.credentials.s3_bucket,
    region: Rails.application.credentials.s3_region,
    access_key_id: Rails.application.credentials.s3_access_key_id,
    secret_access_key: Rails.application.credentials.s3_secret_access_key,
    endpoint: Rails.application.credentials.s3_endpoint,
    copy_options: {},
  }
  Shrine.storages = {
    cache: Shrine::Storage::S3.new(**s3_options, prefix: "cache"),
    store: Shrine::Storage::S3.new(**s3_options, prefix: "store", public: true),
  }
  Shrine.plugin :url_options, store: { host: Rails.application.credentials.s3_public_endpoint }
elsif Rails.env.test?
  Shrine.storages = {
    cache: Shrine::Storage::Memory.new,
    store: Shrine::Storage::Memory.new,
  }
else # development
  Shrine.storages = {
    cache: Shrine::Storage::FileSystem.new("public", prefix: "uploads/cache"),
    store: Shrine::Storage::FileSystem.new("public", prefix: "uploads/store"),
  }
end

Shrine.plugin :activerecord
Shrine.plugin :cached_attachment_data
Shrine.plugin :restore_cached_data
Shrine.plugin :derivatives
Shrine.plugin :validation
Shrine.plugin :validation_helpers
Shrine.plugin :determine_mime_type
Shrine.plugin :remote_url, max_size: 1*1024*1024
