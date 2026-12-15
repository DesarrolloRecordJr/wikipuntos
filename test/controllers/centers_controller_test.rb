require "test_helper"

class CentersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)
    @zone = zones(:one)
    @center = Center.create!(
      name: "Centro de prueba",
      zone: @zone
    )

    post login_path, params: {
      email: @user.email,
      password: "password123"
    }
  end

  test "should get index" do
    get centers_path

    assert_response :success
  end

  test "should get new" do
    get new_center_path

    assert_response :success
  end

  test "should create center" do
    assert_difference("Center.count", 1) do
      post centers_path, params: {
        center: {
          name: "Centro nuevo",
          zone_id: @zone.id
        }
      }
    end

    assert_redirected_to centers_path
  end

  test "should update center" do
    patch center_path(@center), params: {
      center: {
        name: "Centro actualizado"
      }
    }

    assert_redirected_to centers_path
    assert_equal "Centro actualizado", @center.reload.name
  end

  test "should destroy center" do
    assert_difference("Center.count", -1) do
      delete center_path(@center)
    end

    assert_redirected_to centers_path
  end
end