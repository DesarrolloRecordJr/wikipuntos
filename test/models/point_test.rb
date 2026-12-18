require "test_helper"

class PointTest < ActiveSupport::TestCase
  setup do
    @point = Point.new(
      code: "001",
      name: "Punto de prueba",
      address: "Calle 10",
      phone: "3001234567",
      zone: zones(:one),
      center: centers(:one),
      technology: technologies(:one)
    )
  end

  test "should be valid with all required attributes" do
    assert @point.valid?
  end

  test "should be invalid without code" do
    @point.code = nil

    assert_not @point.valid?
  end

  test "should be invalid without name" do
    @point.name = nil

    assert_not @point.valid?
  end

  test "should be invalid without address" do
    @point.address = nil

    assert_not @point.valid?
  end

  test "should be invalid without phone" do
    @point.phone = nil

    assert_not @point.valid?
  end

  test "should be invalid with non numeric code" do
    @point.code = "ABC123"

    assert_not @point.valid?
    assert_includes @point.errors[:code], "debe contener únicamente números"
  end

  test "should preserve leading zeros in code" do
    @point.code = "00125"

    assert @point.valid?
    assert_equal "00125", @point.code
  end

  test "should be invalid without zone" do
    @point.zone = nil

    assert_not @point.valid?
  end

  test "should be invalid without center" do
    @point.center = nil

    assert_not @point.valid?
  end

  test "should be invalid when the center belongs to another zone" do
    @point.center = centers(:two)

    assert_not @point.valid?
    assert_includes @point.errors[:center_id], "debe pertenecer a la zona seleccionada"
  end

  test "should be invalid without technology" do
    @point.technology = nil

    assert_not @point.valid?
  end
end