# frozen_string_literal: true

require_relative "ruby_hashmap/version"
require_relative "ruby_hashmap/hashmap"

# Main app class
class MyApp
  def initialize
    @hashmap = HashMap.new(0.75, 16)
  end
end

# ----------------
# run code

test = HashMap.new(0.75, 16)

test.set("apple", "red")
test.set("banana", "yellow")
test.set("carrot", "orange")
test.set("dog", "brown")
test.set("elephant", "gray")
test.set("frog", "green")
test.set("grape", "purple")
test.set("hat", "black")
test.set("ice cream", "white")
test.set("jacket", "blue")
test.set("kite", "pink")
test.set("lion", "golden")

p test.entries
puts "current length is #{test.length}"

test.set("rat", "grey")
test.set("paper", "white")
test.set("wood", "brown")
test.set("tennis ball", "yellow")

puts
p test.entries
puts "current length is #{test.length}"

test.set("lion", "yellowish")
puts "updated lion"
test.remove("hat")
puts "removed hat"

puts
p test.entries
puts "current length is #{test.length}"

puts "keys: #{test.keys}"
puts "values: #{test.values}"
puts "has wood? - #{test.has?("wood")}"
puts "has tap? - #{test.has?("tap")}"
test.clear
puts "cleared"

puts
p test.entries
