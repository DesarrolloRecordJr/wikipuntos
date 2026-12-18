require "test_helper"

class RolesControllerTest < ActionDispatch::IntegrationTest
  test "should redirect unauthenticated users to login" do
    get roles_url

    assert_redirected_to login_url
  end

  test "should allow administrators to access roles index" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    get roles_url

    assert_response :success
  end

  test "should redirect non admin users to points" do
    user = users(:two)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    get roles_url

    assert_redirected_to points_url
  end
    test "should create role" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_difference("Role.count", 1) do
      post roles_url, params: {
        role: {
          code: 3,
          description: "Supervisor"
        }
      }
    end

    assert_redirected_to roles_url
    assert_equal "Supervisor", Role.last.description
  end
    test "should update role" do
    user = users(:one)
    role = roles(:two)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    patch role_url(role), params: {
      role: {
        description: "Operador"
      }
    }

    assert_redirected_to roles_url
    assert_equal "Operador", role.reload.description
  end
    test "should not create role with invalid attributes" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_no_difference("Role.count") do
      post roles_url, params: {
        role: {
          code: nil,
          description: ""
        }
      }
    end

    assert_response :unprocessable_entity
  end
end