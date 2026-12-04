class ProductsController < ApplicationController
  def index
    @q = Product.ransack(params[:q]) # Якщо використовується ransack, або базова фільтрація:
    @products = Product.all
    @products = @products.where(category_id: params[:category_id]) if params[:category_id].present?
    @products = @products.page(params[:page]).per(9) # Пагінація Kaminari
    @categories = Category.all
  end

  def show
    @product = Product.find(params[:id])
  end

  # Інженерний калькулятор витрат сумішей (згідно з п. 1.4 та 3.1.3 SRS)[cite: 2]
  def calculator
    @products = Product.all
    if params[:product_id].present? && params[:area].present? && params[:layer_thickness].present?
      @selected_product = Product.find(params[:product_id])
      area = params[:area].to_f               # Площа у м²
      thickness = params[:layer_thickness].to_f # Товщина шару в мм

      # Формула: Загальна вага = площа * товщина * норма витрати на 1 мм
      total_kg = area * thickness * @selected_product.consumption

      # Округлення кількості мішків у більшу сторону (згідно з п. 3.2.3 та 3.3 SRS)[cite: 2]
      @bags_needed = (total_kg / @selected_product.weight).ceil
      @total_weight = @bags_needed * @selected_product.weight
      @total_cost = @bags_needed * @selected_product.price
    end
  end
end