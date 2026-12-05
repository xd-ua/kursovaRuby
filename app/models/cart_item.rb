class CartItem < ApplicationRecord
  belongs_to :cart
  belongs_to :product

  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  def total_price
    product.price * quantity
  end

  def total_weight
    product.weight * quantity
  end
end
