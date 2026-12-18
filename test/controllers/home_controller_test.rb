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

  test "non admin users are redirected to the points list" do
    user = users(:two)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    get root_url

    assert_redirected_to points_url
  end

  test "non admin users land on the points list after login" do
    user = users(:two)

    post login_url, params: {
      email: user.email,
      password: "password123"
    }

    assert_redirected_to points_url
  end
end