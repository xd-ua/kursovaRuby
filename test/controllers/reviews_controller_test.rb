require "test_helper"

class ReviewsControllerTest < ActionDispatch::IntegrationTest
  test "гість не може залишити відгук" do
    post product_reviews_path(products(:plaster)), params: { review: { rating: 5, body: "Супер" } }
    assert_redirected_to new_user_session_path
  end

  test "користувач залишає один відгук на товар" do
    sign_in users(:buyer)
    assert_difference "Review.count", 1 do
      post product_reviews_path(products(:plaster)), params: { review: { rating: 5, body: "Супер" } }
    end
    assert_no_difference "Review.count" do
      post product_reviews_path(products(:plaster)), params: { review: { rating: 4, body: "Ще раз" } }
    end
  end
end
