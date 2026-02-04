class Car < Vehicle
  validates :doors_count, :transmission_type, :fuel_type, presence: true

  validates :doors_count, inclusion: {
    in: [ 2, 3, 4, 5 ]
  }
  validates :transmission_type, inclusion: {
    in: %w[manual automatic cvt]
  }
  validates :fuel_type, inclusion: {
    in: %w[petrol diesel electric hybrid]
  }

  def passenger_capacity
    case doors_count
    when 2 then 2
    when 3 then 4
    when 4, 5 then 5
    end
  end

  def detailed_info
    "#{base_info}, #{doors_count} дверей, #Тип трансмиссии: {transmission_type}, Тип топлива: #{fuel_type}"
  end
end
