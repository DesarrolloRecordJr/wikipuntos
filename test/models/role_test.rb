require "test_helper"

class RoleTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    role = Role.new(code: 3, description: "Supervisor")

    assert role.valid?
  end

  test "should require a code" do
    role = Role.new(description: "Supervisor")

    assert_not role.valid?
    assert_includes role.errors[:code], "can't be blank"
  end

  test "should require a description" do
    role = Role.new(code: 3)

    assert_not role.valid?
    assert_includes role.errors[:description], "can't be blank"
  end

  test "should require a unique code" do
    role = Role.new(code: roles(:one).code, description: "Supervisor")

    assert_not role.valid?
    assert_includes role.errors[:code], "has already been taken"
  end

  test "should only allow integer codes" do
    role = Role.new(code: 2.5, description: "Supervisor")

    assert_not role.valid?
  end

  test "should limit description to 150 characters" do
    role = Role.new(code: 3, description: "A" * 151)

    assert_not role.valid?
  end

  test "should not destroy role when it has user assignments" do
    role = roles(:one)

    assert_not role.destroy
    assert_not_empty role.errors[:base]
  end
end
