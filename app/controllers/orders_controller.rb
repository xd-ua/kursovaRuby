class OrdersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_order, only: [ :show, :pay ]

  def index
    @orders = current_user.orders.order(created_at: :desc)
  end

  def show
  end

  def new
    @cart = current_cart
    if @cart.empty?
      redirect_to cart_path, alert: "Кошик порожній"
      return
    end
    @order = Order.new(
      customer_name: current_user.email.split("@").first,
      phone: "",
      address: ""
    )
  end

  def create
    @cart = current_cart
    if @cart.empty?
      redirect_to cart_path, alert: "Кошик порожній"
      return
    end

    @order = current_user.orders.build(order_params)
    @order.total_price = @cart.total_price
    @order.total_weight = @cart.total_weight
    @order.status = "new"
    @order.payment_status = "pending"

    if @order.save
      @cart.cart_items.each do |item|
        @order.order_items.create!(
          product: item.product,
          quantity: item.quantity,
          price: item.product.price
        )
      end

      # Очищаємо кошик
      @cart.cart_items.destroy_all

      redirect_to order_path(@order), notice: "Замовлення успішно створено! №#{@order.id}"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Імітація оплати
  def pay
    if @order.user != current_user
      redirect_to orders_path, alert: "Немає доступу"
      return
    end

    if @order.paid?
      redirect_to order_path(@order), notice: "Замовлення вже оплачено"
      return
    end

    @order.mark_as_paid!
    redirect_to order_path(@order), notice: "Оплату успішно підтверджено (імітація)"
  end

  private

  def set_order
    @order = current_user.orders.find(params[:id])
  end

  def order_params
    params.require(:order).permit(
      :customer_name, :phone, :address, :delivery_method,
      :payment_method, :comment
    )
  end
end
