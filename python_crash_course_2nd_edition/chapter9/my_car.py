from car import Car

my_new_car = Car('audi', 'a4', 2024)
print(my_new_car.get_description_name())

my_new_car.update_odometer(23_500)
my_new_car.read_odometer()

#my_new_car.update_odometer(13)
my_new_car.increment_odometer(100)
my_new_car.read_odometer()