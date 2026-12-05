require "test_helper"

class OrdersControllerTest < ActionDispatch::IntegrationTest
  test "гостя перенаправляє на вхід" do
    get orders_path
    assert_redirected_to new_user_session_path
  end

  test "замовлення створюється з кошика" do
    sign_in users(:buyer)
    post add_to_cart_path(products(:plaster)), params: { quantity: 2 }

    assert_difference "Order.count", 1 do
      post orders_path, params: { order: {
        customer_name: "Іван", phone: "+380501112233",
        address: "Київ, НП №1", delivery_method: "courier", payment_method: "cash"
      } }
    end

    order = users(:buyer).orders.order(:created_at).last
    assert_redirected_to order_path(order)
    assert_equal 300, order.total_price
    assert_equal "new", order.status
    assert_empty users(:buyer).reload.cart.cart_items
  end

  test "оплата (імітація) позначає замовлення оплаченим" do
    sign_in users(:buyer)
    post pay_order_path(orders(:first_order))
    assert orders(:first_order).reload.paid?
  end

  test "чуже замовлення недоступне" do
    sign_in users(:admin)
    get order_path(orders(:first_order))
    assert_response :not_found
  end
end
