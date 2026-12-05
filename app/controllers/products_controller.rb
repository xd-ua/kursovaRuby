class ProductsController < ApplicationController
  SORTS = {
    "price_asc"  => { price: :asc },
    "price_desc" => { price: :desc },
    "name"       => { name: :asc },
    "newest"     => { created_at: :desc }
  }.freeze

  def index
    @categories = Category.all
    @products = Product.includes(:category, :reviews)
    @products = @products.where(category_id: params[:category_id]) if params[:category_id].present?

    if params[:q].present?
      pattern = "%#{Product.sanitize_sql_like(params[:q].strip)}%"
      @products = @products.where("products.name ILIKE :q OR products.description ILIKE :q", q: pattern)
    end

    @products = @products.order(SORTS.fetch(params[:sort], { id: :asc })).page(params[:page]).per(9)
  end

  def show
    @product = Product.find(params[:id])
    @reviews = @product.reviews.includes(:user).order(created_at: :desc)
    @review = Review.new
  end

  def calculator
    @products = Product.all
    if params[:product_id].present? && params[:area].present? && params[:layer_thickness].present?
      @selected_product = Product.find(params[:product_id])
      area = params[:area].to_f
      thickness = params[:layer_thickness].to_f

      total_kg = area * thickness * @selected_product.consumption
      @bags_needed = (total_kg / @selected_product.weight).ceil
      @total_weight = @bags_needed * @selected_product.weight
      @total_cost = @bags_needed * @selected_product.price
    end
  end
end
