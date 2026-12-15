class Technology < ApplicationRecord
    has_many :points, inverse_of: :technology
    validates :name, presence:true, uniqueness: true
    validates :name, length: { maximum: 150 }
end
