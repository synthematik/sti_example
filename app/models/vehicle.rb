class Vehicle < ApplicationRecord
  validates :brand, :model, :year, presence: true
  validates :price, numericality: { greater_than: 0 }, allow_nil: true

  def full_name
    "#{year} #{brand} #{model}"
  end

  def base_info
    "Название: #{full_name}, (Цвет: #{color || 'без цвета'})"
  end
end
