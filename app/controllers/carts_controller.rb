class CartsController < ApplicationController
  def show
    @cart_items = session[:cart] || {}
    @products = Product.where(id: @cart_items.keys)
  end

  def add
    product_id = params[:id].to_s
    session[:cart] ||= {}
    session[:cart][product_id] = (session[:cart][product_id] || 0) + 1
    redirect_back(fallback_location: root_path, notice: "Товар успішно додано до кошика!")
  end

  def update
  product_id = params[:id].to_s

  unless session[:cart]&.key?(product_id)
    redirect_to cart_path, alert: "Товар не знайдено в кошику."
    return
  end

  quantity_param = params[:quantity].to_s

  unless quantity_param.match?(/\A[1-9]\d*\z/)
    redirect_to cart_path, alert: "Введіть коректну кількість товару."
    return
  end

  new_quantity = quantity_param.to_i

  session[:cart][product_id] = new_quantity

  redirect_to cart_path, notice: "Кількість товару оновлено."
    end
    
  def remove
    product_id = params[:id].to_s
    session[:cart]&.delete(product_id)
    redirect_to cart_path, alert: "Товар видалено з кошика."
  end
end