require "test_helper"

class PointsControllerTest < ActionDispatch::IntegrationTest
  setup do
    user = users(:one)
    post login_url, params: {
      email: user.email,
      password: "password123"
    }
  end

  test "shows the points list with shared navigation" do
    get points_url

    assert_response :success
    assert_select "h1", "Puntos"
    assert_select "nav[aria-label='Navegación móvil'] a", text: "Zonas"
  end

  test "renders point creation, detail, and edit pages" do
    point = points(:one)

    get new_point_url
    assert_response :success
    assert_select "form[data-point-wizard]"
    assert_select "[data-step-panel]", 5
    assert_select "input[name='point[retirement_date]']", count: 0
    assert_select "#point_center_id option[data-zone-id='#{zones(:one).id}']", text: centers(:one).name
    assert_select "script[src*='point_wizard']"

    get point_url(point)
    assert_response :success

    get edit_point_url(point)
    assert_response :success
  end

  test "creates a point" do
    assert_difference("Point.count", 1) do
      post points_url, params: {
        point: {
          code: "00991",
          name: "Punto de integración",
          address: "Calle 99",
          phone: "3001234567",
          zone_id: zones(:one).id,
          center_id: centers(:one).id,
          technology_id: technologies(:one).id,
          retirement_date: Date.current
        }
      }
    end

    assert_redirected_to points_url
    assert_nil Point.find_by!(code: "00991").retirement_date
  end

  test "updates a point" do
    point = points(:one)

    patch point_url(point), params: { point: { name: "Punto actualizado" } }

    assert_redirected_to points_url
    assert_equal "Punto actualizado", point.reload.name
  end

  test "deletes a point" do
    point = points(:one)

    assert_difference("Point.count", -1) do
      delete point_url(point)
    end

    assert_redirected_to points_url
  end
end
