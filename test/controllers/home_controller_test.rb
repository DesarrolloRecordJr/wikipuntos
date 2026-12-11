require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    user = users(:one)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    get home_index_url

    assert_response :success
  end
end