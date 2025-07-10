require "test_helper"

class CastsControllerTest < ActionDispatch::IntegrationTest
  setup do
    post login_post_url, params: {
                           email_address: users(:one).email_address,
                           password: "password",
                         }
  end

  test "should get index" do
    get casts_index_url
    assert_response :success
  end

  test "should get new" do
    get casts_new_url
    assert_response :success
  end

  test "should get create" do
    get casts_create_url
    assert_response :success
  end
end
