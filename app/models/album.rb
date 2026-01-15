class Album < ApplicationRecord
  include CoverUploader::Attachment(:cover)

  # ASSOCIATIONS
  belongs_to :artist, counter_cache: true, touch: true

  # VALIDATIONS
  validates :title, presence: true, uniqueness: {scope: :artist_id}
end
