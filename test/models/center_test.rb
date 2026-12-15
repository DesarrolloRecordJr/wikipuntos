require "test_helper"

class CenterTest < ActiveSupport::TestCase
  test "should be valid with name and zone" do
    center = Center.new(
      name: "Centro de prueba",
      zone: zones(:one)
    )

    assert center.valid?
  end

  test "should be invalid without name" do
    center = Center.new(zone: zones(:one))

    assert_not center.valid?
    assert_includes center.errors[:name], "can't be blank"
  end

  test "should be invalid without zone" do
    center = Center.new(name: "Centro sin zona")

    assert_not center.valid?
  end
end