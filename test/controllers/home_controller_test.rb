require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "головна сторінка відкривається" do
    get root_url
    assert_response :success
  end
end
