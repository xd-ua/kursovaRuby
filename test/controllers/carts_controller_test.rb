require "test_helper"

class CartsControllerTest < ActionDispatch::IntegrationTest
  test "гість додає товар у кошик" do
    assert_difference -> { CartItem.sum(:quantity) }, 2 do
      post add_to_cart_path(products(:plaster)), params: { quantity: 2 }
    end
    get cart_path
    assert_response :success
    assert_match products(:plaster).name, response.body
  end

  test "після входу гостьовий кошик зливається з кошиком користувача" do
    post add_to_cart_path(products(:plaster)), params: { quantity: 2 }
    post user_session_path, params: {
      user: { email: users(:buyer).email, password: "password" }
    }
    follow_redirect!
    assert_equal 2, users(:buyer).reload.cart.items_count
  end
end
