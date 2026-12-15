class Center < ApplicationRecord
  belongs_to :zone

  validates :name, presence: true
  validates :zone_id, presence: true
end
