::Vehicle.destroy_all

puts "Создание автомобилей..."
Car.create!([
    {
      brand: 'Toyota',
      model: 'Camry',
      year: 2023,
      color: 'Серебристый',
      price: 2500000,
      doors_count: 4,
      transmission_type: 'automatic',
      fuel_type: 'hybrid'
    },
    {
      brand: 'BMW',
      model: 'M3',
      year: 2024,
      color: 'Синий',
      price: 6500000,
      doors_count: 2,
      transmission_type: 'manual',
      fuel_type: 'petrol'
    },
    {
      brand: 'Tesla',
      model: 'Model 3',
      year: 2024,
      color: 'Белый',
      price: 4000000,
      doors_count: 4,
      transmission_type: 'automatic',
      fuel_type: 'electric'
    } ])

puts "Создание мотоциклов..."
Motorcycle.create!([
    {
     brand: 'Honda',
     model: 'CBR600RR',
     year: 2023,
     color: 'Красный',
     price: 800000,
     engine_capacity: 600,
     bike_type: 'sport'
    },
    {
     brand: 'Harley-Davidson',
     model: 'Street 750',
     year: 2022,
     color: 'Черный',
     price: 950000,
     engine_capacity: 750,
     bike_type: 'cruiser'
    },
    {
     brand: 'BMW',
     model: 'R1250GS',
     year: 2024,
     color: 'Серый',
     price: 1800000,
     engine_capacity: 1250,
     bike_type: 'adventure'
    } ])

puts "Создание грузовиков..."
Truck.create!([
    {
      brand: 'Volvo',
      model: 'FH16',
      year: 2023,
      color: 'Белый',
      price: 8000000,
      cargo_capacity: 25.0,
      axles_count: 3,
      trailer_compatible: true
    },
    {
      brand: 'MAN',
      model: 'TGX',
      year: 2024,
      color: 'Синий',
      price: 7500000,
      cargo_capacity: 20.0,
      axles_count: 2,
      trailer_compatible: true
    },
    {
      brand: 'Mercedes-Benz',
      model: 'Sprinter',
      year: 2023,
      color: 'Серебристый',
      price: 3500000,
      cargo_capacity: 1.5,
      axles_count: 2,
      trailer_compatible: false
    } ])
