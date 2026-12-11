require "test_helper"

class UserRoleTest < ActiveSupport::TestCase
  test "should not allow duplicate user_role" do
    user_role = UserRole.new(
      user: users(:one),
      role: roles(:two)
    )
    assert user_role.valid?
  end

  test "should allow unique user_role" do
    user_role = UserRole.new(
      user: users(:one),
      role: roles(:one)
    )
    assert_not user_role.valid?
  end
end
