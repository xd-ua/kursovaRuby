class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :merge_guest_cart

  helper_method :current_cart, :cart_items_count

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :email ])
    devise_parameter_sanitizer.permit(:account_update, keys: [ :email ])
  end

  # Після входу переносимо товари з гостьового кошика в кошик користувача
  def merge_guest_cart
    return unless user_signed_in? && session[:cart_id]

    guest_cart = Cart.find_by(id: session.delete(:cart_id))
    return if guest_cart.nil? || guest_cart.user_id.present?

    user_cart = current_user.cart || current_user.create_cart!
    guest_cart.cart_items.includes(:product).each do |item|
      user_cart.add_product(item.product, item.quantity)
    end
    guest_cart.destroy
  end


  # Гібридний кошик: БД для залогінених, session для гостей
  def current_cart
    if user_signed_in?
      @current_cart ||= current_user.cart || current_user.create_cart!
    else
      # Для гостей використовуємо session[:cart_id] + fallback на session-хеш (старий спосіб)
      if session[:cart_id]
        @current_cart ||= Cart.find_by(id: session[:cart_id])
      end

      if @current_cart.nil?
        @current_cart = Cart.create!
        session[:cart_id] = @current_cart.id
      end
      @current_cart
    end
  end

  def cart_items_count
    current_cart.items_count
  rescue
    0
  end

  def require_admin!
    unless user_signed_in? && current_user.admin?
      redirect_to root_path, alert: "Доступ лише для адміністратора"
    end
  end
end
