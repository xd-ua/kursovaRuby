require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "фікстура валідна" do
    assert products(:plaster).valid?
  end

  test "ціна має бути більшою за нуль" do
    product = products(:plaster)
    product.price = 0
    assert_not product.valid?
  end

  test "середній рейтинг" do
    product = products(:plaster)
    Review.create!(user: users(:buyer), product: product, rating: 5)
    Review.create!(user: users(:admin), product: product, rating: 4)
    assert_equal 4.5, product.average_rating
    assert_equal 2, product.reviews_count
  end
end
