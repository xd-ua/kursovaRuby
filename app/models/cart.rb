class Cart < ApplicationRecord
  belongs_to :user, optional: true
  has_many :cart_items, dependent: :destroy
  has_many :products, through: :cart_items

  def add_product(product, quantity = 1)
    quantity = quantity.to_i
    quantity = 1 if quantity < 1

    current_item = cart_items.find_by(product_id: product.id)
    if current_item
      current_item.quantity += quantity
      current_item.save!
    else
      current_item = cart_items.create!(product: product, quantity: quantity)
    end
    current_item
  end

  def update_quantity(product_id, quantity)
    quantity = quantity.to_i
    item = cart_items.find_by(product_id: product_id)
    return false unless item

    if quantity <= 0
      item.destroy
    else
      item.update!(quantity: quantity)
    end
    true
  end

  def remove_product(product_id)
    cart_items.find_by(product_id: product_id)&.destroy
  end

  def total_price
    cart_items.includes(:product).sum { |item| item.total_price }
  end

  def total_weight
    cart_items.includes(:product).sum { |item| item.total_weight }
  end

  def empty?
    cart_items.empty?
  end

  def items_count
    cart_items.sum(:quantity)
  end
end
