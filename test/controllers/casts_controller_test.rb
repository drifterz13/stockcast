require "test_helper"
require "minitest/autorun"

class CastsControllerTest < ActionDispatch::IntegrationTest
  setup do
    post login_post_url, params: {
                           email_address: users(:one).email_address,
                           password: "password",
                         }
  end

  test "should get new catalog cast" do
    get new_catalog_cast_url catalogs(:one)
    assert_response :success
  end

  test "should create catalog cast" do
    catalog = catalogs(:one)
    CastGenerateJob.stub :perform_later, nil do
      assert_difference -> { Cast.count }, 1 do
        post catalog_casts_url(catalog), params: {
                                           cast: { name: "AAPL stock summary", prompt: "Summary AAPL news for the last 1 week" },
                                         }
      end
      assert_redirected_to catalog_casts_url(catalog)
    end
  end

  test "should render catalog cast when submission failed" do
    catalog = catalogs(:one)
    assert_difference -> { Cast.count }, 0 do
      post catalog_casts_url(catalog), params: {
                                         cast: { name: "", prompt: "" },
                                       }
    end
    assert_routing new_catalog_cast_url, controller: "casts", action: "new", catalog_id: catalog.id.to_s
  end
end
