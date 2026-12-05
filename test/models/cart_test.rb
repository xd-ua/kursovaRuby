require "test_helper"

class CartTest < ActiveSupport::TestCase
  setup do
    @cart = Cart.create!
    @product = products(:plaster)
  end

  test "додавання того ж товару збільшує кількість" do
    @cart.add_product(@product, 2)
    @cart.add_product(@product, 1)
    assert_equal 1, @cart.cart_items.count
    assert_equal 3, @cart.items_count
  end

  test "сума та вага" do
    @cart.add_product(@product, 3)
    assert_equal 450, @cart.total_price
    assert_equal 75, @cart.total_weight
  end

  test "нульова кількість видаляє позицію" do
    @cart.add_product(@product, 2)
    @cart.update_quantity(@product.id, 0)
    assert @cart.reload.empty?
  end
end
