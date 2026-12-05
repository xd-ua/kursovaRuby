class CartsController < ApplicationController
  def show
    @cart = current_cart
    @cart_items = @cart.cart_items.includes(:product)
  end

  def add
    product = Product.find(params[:id])
    quantity = (params[:quantity] || 1).to_i
    quantity = 1 if quantity < 1

    current_cart.add_product(product, quantity)

    redirect_back fallback_location: root_path, notice: "«#{product.name}» додано до кошика"
  end

  def update
    product_id = params[:id]
    quantity = params[:quantity].to_i

    if current_cart.update_quantity(product_id, quantity)
      redirect_to cart_path, notice: "Кількість оновлено"
    else
      redirect_to cart_path, alert: "Товар не знайдено в кошику"
    end
  end

  def remove
    current_cart.remove_product(params[:id])
    redirect_to cart_path, notice: "Товар видалено з кошика"
  end
end
