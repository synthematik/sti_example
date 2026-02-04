# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_02_04_173327) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "vehicles", force: :cascade do |t|
    t.integer "axles_count", comment: "Кол-во осей"
    t.string "bike_type", comment: "Тип мотоцикла (спорт, кросс и тд)"
    t.string "brand", null: false, comment: "Марка"
    t.decimal "cargo_capacity", precision: 8, scale: 2, comment: "Грузоподъемность в тоннах"
    t.string "color", comment: "Цвет"
    t.datetime "created_at", null: false
    t.integer "doors_count", comment: "Кол-во дверей"
    t.integer "engine_capacity", comment: "Объем двигателя"
    t.string "fuel_type", comment: "Тип топлива"
    t.string "model", null: false, comment: "Модель"
    t.decimal "price", precision: 10, scale: 2, comment: "Цена"
    t.boolean "trailer_compatible", comment: "Совместимость с прицепом"
    t.string "transmission_type", comment: "Тип коробки передач"
    t.string "type", null: false
    t.datetime "updated_at", null: false
    t.integer "year", null: false, comment: "Год выпуска"
    t.index ["type"], name: "index_vehicles_on_type"
  end
end
