require "test_helper"

class TechnologyTest < ActiveSupport::TestCase
  test "should be valid with name" do
    technology = Technology.new(name: "Tecnología de prueba")

    assert technology.valid?
  end

  test "should be invalid without name" do
    technology = Technology.new

    assert_not technology.valid?
    assert_includes technology.errors[:name], "can't be blank"
  end

  test "should be invalid with duplicate name" do
    Technology.create!(name: "Tecnología duplicada")

    technology = Technology.new(name: "Tecnología duplicada")

    assert_not technology.valid?
  end

  test "should be invalid when name exceeds 150 characters" do
    technology = Technology.new(name: "T" * 151)

    assert_not technology.valid?
  end
end