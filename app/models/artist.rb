class Artist < ApplicationRecord
  # ASSOCIATIONS
  has_many :albums, dependent: :destroy, strict_loading: true

  # VALIDATIONS
  validates :name, presence: true, uniqueness: {case_sensitive: false}

  # Only allow http:// and https:// URL schemes.
  validates :website, format: {
    with: URI::DEFAULT_PARSER.make_regexp(%w[http https]),
    allow_blank: true
  }
end
