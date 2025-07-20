require "test_helper"

class CatalogsControllerTest < ActionDispatch::IntegrationTest
  test "should not allow unauthenticated request" do
    get catalogs_url
    assert_redirected_to login_url
  end

  test "should returns catalogs" do
    post login_post_url, params: { email_address: users(:one).email_address, password: "password" }

    get catalogs_url
    assert_response :success
  end

  test "should create catalog" do
    post login_post_url, params: { email_address: users(:one).email_address, password: "password" }
    assert_difference -> { Catalog.count }, 1 do
      post catalogs_url, params: {
                           catalog: { name: "AAPL collection", description: "My AAPL stock cast catalog" },
                         }
    end
  end

  test "should render new catalog page, when submission failed" do
    post login_post_url, params: { email_address: users(:one).email_address, password: "password" }
    assert_no_difference -> { Catalog.count } do
      post catalogs_url, params: {
                           catalog: { name: "", description: "My AAPL stock cast catalog" },
                         }
    end
    assert_response :unprocessable_entity
    assert_routing new_catalog_url, controller: "catalogs", action: "new"
  end
end
