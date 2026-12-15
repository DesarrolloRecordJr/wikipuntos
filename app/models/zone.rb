class Zone < ApplicationRecord
    has_many :centers, inverse_of: :zone
    validates :name, presence: true, uniqueness: true
    validates :code, presence: true, uniqueness: true
end
