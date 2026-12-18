class Point < ApplicationRecord
  belongs_to :zone
  belongs_to :center
  belongs_to :technology

  validates :code, presence: true
  validates :name, presence: true
  validates :address, presence: true
  validates :phone, presence: true

  validates :code, format:{
    with: /\A\d+\z/,
    message: "debe contener únicamente números"
  }

  validate :center_belongs_to_selected_zone

  private

  def center_belongs_to_selected_zone
    return if center.blank? || zone.blank? || center.zone_id == zone.id

    errors.add(:center_id, "debe pertenecer a la zona seleccionada")
  end
end
