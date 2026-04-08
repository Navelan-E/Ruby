class Vehicle
    def buy
        if @status == "available"
            puts "You have bought a #{@model} #{@type}."
            @status = "sold"
        else
            puts "Sorry, the #{@model} #{@type} is currently not available."
        end
    end

    def display_info
        puts "Model: #{@model}, Type: #{@type}, Status: #{@status}"
    end

    def self.available_vehicles(vehicles)
        vehicles.select { |vehicle| vehicle.status == "available" }
    end
end

class Car < Vehicle
    attr_accessor :model, :type, :status

    def initialize(model, type)
        @model = model
        @type = type
        @status = "available"
    end
end

class Bike < Vehicle
    attr_accessor :model, :type, :status

    def initialize(model, type)
        @model = model
        @type = type
        @status = "available"
    end
end

vehicles = []
vehicles << Car.new("Toyota", "Sedan")
vehicles << Car.new("Honda", "SUV")
vehicles << Bike.new("Yamaha", "Sport")
vehicles.each { |vehicle| vehicle.display_info }
vehicles[0].buy
vehicles.each { |vehicle| vehicle.display_info }
puts "Available vehicles:"
Vehicle.available_vehicles(vehicles).each do |vehicle|
  vehicle.display_info
end