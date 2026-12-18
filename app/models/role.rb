class Role < ApplicationRecord
    has_many :user_roles, dependent: :restrict_with_error
    has_many :users, through: :user_roles
    has_many :role_permissions, dependent: :destroy
    has_many :permissions, through: :role_permissions

    validates :code, presence: true, uniqueness: true,
                     numericality: { only_integer: true}

    validates :description, presence: true, length: { maximum: 150 }
end
