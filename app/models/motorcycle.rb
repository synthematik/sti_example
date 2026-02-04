class Motorcycle < Vehicle
  validates :engine_capacity, :bike_type, presence: true
  validates :engine_capacity, numericality: {
    only_integer: true,
    greater_than: 50
  }
  validates :bike_type, inclusion: {
    in: %w[sport cruiser touring adventure]
  }

  def engine_size_category
    case engine_capacity
    when 0..125 then "Легкий"
    when 126..400 then "Средний"
    when 401..750 then "Тяжелый"
    else "Супертяжелый"
    end
  end

  def detailed_info
    "#{base_info}, Объем двигателя: #{engine_capacity} см³ , Тип мотоцикла: #{bike_type}"
  end
end
