class Permission < ApplicationRecord
    has_many :role_permissions, dependent: :restrict_with_error
    has_many :roles, through: :role_permissions

    validates :name, presence: true, uniqueness: true, length: { maximum: 100 }
    validates :description, presence: true, length: { maximum: 255 }
end
