class ApplicationController < ActionController::Base
  allow_browser versions: :modern

  before_action :configure_permitted_parameters, if: :devise_controller?

  helper_method :current_cart, :cart_items_count

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:email])
    devise_parameter_sanitizer.permit(:account_update, keys: [:email])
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
