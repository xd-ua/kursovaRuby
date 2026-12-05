require "test_helper"

class OrderTest < ActiveSupport::TestCase
  test "фікстура валідна" do
    assert orders(:first_order).valid?
  end

  test "телефон обов'язковий" do
    order = orders(:first_order)
    order.phone = ""
    assert_not order.valid?
  end

  test "mark_as_paid! змінює оплату і статус" do
    order = orders(:first_order)
    order.mark_as_paid!
    assert_equal "paid", order.payment_status
    assert_equal "processing", order.status
  end
end
