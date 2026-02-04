class CreateVehicles < ActiveRecord::Migration[8.1]
  def change
    create_table :vehicles do |t|
      t.string :type, null: false, index: true

      # Общие поля
      t.string :brand, null: false, comment: "Марка"
      t.string :model, null: false, comment: "Модель"
      t.integer :year, null: false, comment: "Год выпуска"
      t.string :color, comment: "Цвет"
      t.decimal :price, precision: 10, scale: 2, comment: "Цена"

      # Специфичные поля для машины
      t.integer :doors_count, comment: "Кол-во дверей"
      t.string :transmission_type, comment: "Тип коробки передач"
      t.string :fuel_type, comment: "Тип топлива"

      # Специфичные поля для мотоцикла
      t.integer :engine_capacity, comment: "Объем двигателя"
      t.string :bike_type, comment: "Тип мотоцикла (спорт, кросс и тд)"

      # Специфичные поля для грузовика
      t.decimal :cargo_capacity, precision: 8, scale: 2, comment: "Грузоподъемность в тоннах"
      t.integer :axles_count, comment: "Кол-во осей"
      t.boolean :trailer_compatible, comment: "Совместимость с прицепом"

      t.timestamps
    end
  end
end
