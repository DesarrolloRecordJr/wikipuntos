
require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)

    post login_url, params: {
      email: @user.email,
      password: "password123"
    }
  end

  test "should get index" do
    get users_url
    assert_response :success
  end

  test "should show user" do
    get user_url(@user)
    assert_response :success
  end

  test "should get new" do
    get new_user_url
    assert_response :success
  end

  test "should create user" do
    assert_difference("User.count", 1) do
      post users_url, params: {
        user: {
          first_name: "Nuevo",
          last_name: "Usuario",
          email: "nuevo@test.com",
          document_number: "100000003",
          password: "password123",
          password_confirmation: "password123"
        }
      }
    end

    assert_redirected_to users_url
  end

  test "should get edit" do
    get edit_user_url(@user)
    assert_response :success
  end

  test "should update user" do
    patch user_url(@user), params: {
      user: { first_name: "Nombre actualizado" }
    }

    assert_redirected_to users_url
    assert_equal "Nombre actualizado", @user.reload.first_name
  end

  test "should deactivate user" do
    delete user_url(@user)

    assert_redirected_to users_url
    assert_not @user.reload.active
  end
end
