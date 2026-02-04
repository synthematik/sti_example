class Truck < Vehicle
  validates :cargo_capacity, :axles_count, presence: true
  validates :cargo_capacity, numericality: { greater_than: 0 }
  validates :axles_count, numericality: {
    only_integer: true,
    greater_than: 1
  }

  def weight_category
    case cargo_capacity
    when 0..3.5 then 'Легкий коммерческий'
    when 3.5..12 then 'Средний'
    else 'Тяжелый'
    end
  end

  def detailed_info
    trailer = trailer_compatible? ? 'с прицепом' : 'без прицепа'

    "#{base_info}, Грузоподъемность: #{cargo_capacity}т, #{axles_count} осей, #{trailer}"
  end
end
