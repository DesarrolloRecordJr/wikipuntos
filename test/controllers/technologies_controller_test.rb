require "test_helper"

class TechnologiesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:one)

    @technology = Technology.create!(
      name: "Tecnología de prueba",
      description: "Descripción de prueba"
    )

    post login_path, params: {
      email: @user.email,
      password: "password123"
    }
  end

  test "should get index" do
    get technologies_path

    assert_response :success
  end

  test "should get new" do
    get new_technology_path

    assert_response :success
  end

  test "should create technology" do
    assert_difference("Technology.count", 1) do
      post technologies_path, params: {
        technology: {
          name: "Tecnología nueva",
          description: "Descripción de la nueva tecnología"
        }
      }
    end

    assert_redirected_to technologies_path
  end

  test "should show technology" do
    get technology_path(@technology)

    assert_response :success
  end

  test "should get edit" do
    get edit_technology_path(@technology)

    assert_response :success
  end

  test "should update technology" do
    patch technology_path(@technology), params: {
      technology: {
        name: "Tecnología actualizada"
      }
    }

    assert_redirected_to technologies_path
    assert_equal "Tecnología actualizada", @technology.reload.name
  end

  test "should destroy technology" do
    assert_difference("Technology.count", -1) do
      delete technology_path(@technology)
    end

    assert_redirected_to technologies_path
  end
end